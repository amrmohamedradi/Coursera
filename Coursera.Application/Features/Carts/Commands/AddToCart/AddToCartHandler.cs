using Coursera.Application.Common.Exceptions;
using Coursera.Application.Common.Interfaces;
using Coursera.Domain.Entities;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;

namespace Coursera.Application.Features.Carts.Commands.AddToCart
{
    public class AddToCartHandler : IRequestHandler<AddToCartCommand>
    {
        private readonly IApplicationDbContext _context;
        private readonly ILogger<AddToCartHandler> _logger;

        public AddToCartHandler(IApplicationDbContext context, ILogger<AddToCartHandler> logger)
        {
            _context = context;
            _logger = logger;
        }

        public async Task Handle(AddToCartCommand request, CancellationToken cancellationToken)
        {
            _logger.LogInformation("User {UserId} adding course {CourseId} to cart", request.UserId, request.CourseId);

            // Validate the course first so we never create an empty cart for a bad id.
            var coursePrice = await _context.Courses
                .AsNoTracking()
                .Where(c => c.Id == request.CourseId)
                .Select(c => (decimal?)c.Price)
                .FirstOrDefaultAsync(cancellationToken)
                ?? throw new NotFoundException("Course not found");

            // A user must not be able to buy the same course twice.
            var alreadyOwned = await _context.Orders
                .AnyAsync(o => o.UserId == request.UserId && o.Items.Any(i => i.CourseId == request.CourseId), cancellationToken);
            if (alreadyOwned)
                throw new ConflictException("You already own this course.");

            var cart = await _context.Carts
                .Include(c => c.Items)
                .FirstOrDefaultAsync(c => c.UserId == request.UserId, cancellationToken);

            if (cart == null)
            {
                // Two concurrent first-time adds can both reach this line. The unique index
                // on Carts.UserId makes the second insert fail (mapped to 409 by the API)
                // instead of silently creating a second cart for the same user.
                cart = new Cart(request.UserId);
                _context.Carts.Add(cart);
            }

            cart.AddItem(request.CourseId, coursePrice);
            await _context.SaveChangesAsync(cancellationToken);

            _logger.LogInformation("Course {CourseId} added to cart for user {UserId}", request.CourseId, request.UserId);
        }
    }
}
