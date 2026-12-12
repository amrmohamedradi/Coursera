using Coursera.Application.Common.Models;
using Coursera.Application.Features.Auth.ExternalLogin;
using Coursera.Application.Features.Auth.Login;
using Coursera.Application.Features.Auth.Refresh;
using Coursera.Application.Features.Auth.Register;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;

namespace Coursera.Api.Controllers
{
    [Route("api/[controller]")]
    [EnableRateLimiting("auth")]
    [ApiController]
    public class AuthController : ControllerBase
    {
        private readonly IMediator _mediator;
        public AuthController(IMediator mediator)
        {
            _mediator = mediator;
        }

        [HttpPost("register")]
        public async Task<IActionResult> Register([FromBody] RegisterCommand command)
        {
            var user = await _mediator.Send(command);
            return Ok(new ApiResponse<object?>(user));
        }
        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] LoginCommand command)
        {
            var user = await _mediator.Send(command);
            return Ok(new ApiResponse<object?>(user));
        }

        [HttpPost("refresh")]
        public async Task<IActionResult> Refresh([FromBody] RefreshTokenCommand command)
        {
            var result = await _mediator.Send(command);
            return Ok(new ApiResponse<object?>(result));
        }

        [HttpPost("external-login")]
        public async Task<IActionResult> ExternalLogin([FromBody] ExternalLoginCommand command)
        {
            var result = await _mediator.Send(command);
            return Ok(new ApiResponse<object?>(result));
        }
    }
}
