using System.Net;
using System.Text.Json;
using Coursera.Application.Common.Exceptions;
using Coursera.Domain.Exceptions;
using Microsoft.EntityFrameworkCore;

namespace Coursera.Api.Middlewares
{
    public class ExceptionMiddleware
    {
        private static readonly JsonSerializerOptions JsonOptions = new()
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase
        };

        private readonly RequestDelegate _next;
        private readonly ILogger<ExceptionMiddleware> _logger;

        public ExceptionMiddleware(RequestDelegate next, ILogger<ExceptionMiddleware> logger)
        {
            _next = next;
            _logger = logger;
        }

        public async Task InvokeAsync(HttpContext context)
        {
            try
            {
                await _next(context);
            }
            catch (OperationCanceledException) when (context.RequestAborted.IsCancellationRequested)
            {
                // Client went away — nothing to send, and not an error worth logging.
            }
            catch (Exception ex)
            {
                var (status, message) = Map(ex);

                if (status >= 500)
                    _logger.LogError(ex, "Unhandled exception for {Method} {Path}", context.Request.Method, context.Request.Path);
                else
                    _logger.LogWarning("Request failed with {Status}: {Message}", status, ex.Message);

                if (context.Response.HasStarted)
                    throw;

                context.Response.Clear();
                context.Response.ContentType = "application/json";
                context.Response.StatusCode = status;

                // Same envelope shape as ApiResponse<T> so the client can always read `success`.
                object body = ex is ValidationException ve
                    ? new { success = false, message, errors = ve.Errors }
                    : new { success = false, message };

                await context.Response.WriteAsync(JsonSerializer.Serialize(body, JsonOptions));
            }
        }

        private static (int Status, string Message) Map(Exception ex) => ex switch
        {
            ValidationException => ((int)HttpStatusCode.BadRequest, ex.Message),
            DomainException => ((int)HttpStatusCode.BadRequest, ex.Message),
            UnauthorizedException or UnauthorizedAccessException => ((int)HttpStatusCode.Unauthorized, ex.Message),
            NotFoundException => ((int)HttpStatusCode.NotFound, ex.Message),
            ConflictException => ((int)HttpStatusCode.Conflict, ex.Message),
            // Lost an optimistic-concurrency race (e.g. double checkout) or hit a unique
            // index (e.g. two parallel first add-to-cart). Safe for the client to retry.
            DbUpdateConcurrencyException => ((int)HttpStatusCode.Conflict,
                "This resource was modified by another request. Please refresh and try again."),
            DbUpdateException => ((int)HttpStatusCode.Conflict,
                "The request conflicts with existing data. Please refresh and try again."),
            // Never leak internal exception messages (SQL, stack details) to clients.
            _ => ((int)HttpStatusCode.InternalServerError, "An unexpected error occurred.")
        };
    }
}
