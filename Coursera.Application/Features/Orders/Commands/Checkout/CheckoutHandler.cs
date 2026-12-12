using Coursera.Application.Common.Exceptions;
using Coursera.Application.Common.Interfaces;
using Coursera.Domain.Entities;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;

namespace Coursera.Application.Features.Orders.Commands.Checkout
{
    public class CheckoutHandler : IRequestHandler<CheckoutCommand, Guid>
    {
        private readonly IApplicationDbContext _context;
        private readonly ILogger<CheckoutHandler> _logger;

        public CheckoutHandler(IApplicationDbContext context, ILogger<CheckoutHandler> logger)
        {
            _context = context;
            _logger = logger;
        }

        public async Task<Guid> Handle(CheckoutCommand request, CancellationToken cancellationToken)
        {
            _logger.LogInformation("User {UserId} starting checkout", request.UserId);

            var cart = await _context.Carts
                .Include(c => c.Items)
                .FirstOrDefaultAsync(c => c.UserId == request.UserId, cancellationToken);

            if (cart == null || cart.Items.Count == 0)
            {
                _logger.LogWarning("Checkout failed for user {UserId} because cart is empty", request.UserId);
                throw new NotFoundException("Cart is empty");
            }

            // Concurrency note: the order insert and the cart-item deletes are saved in ONE
            // SaveChanges (one DB transaction). If the same cart is checked out twice in
            // parallel (double click, two tabs), the second request's DELETEs affect 0 rows,
            // EF raises DbUpdateConcurrencyException and the whole transaction — including
            // the duplicate order — is rolled back (API returns 409). No double charge.
            var order = new Order(request.UserId, cart.Items);
            _context.Orders.Add(order);
            cart.Clear();

            await _context.SaveChangesAsync(cancellationToken);

            _logger.LogInformation("Checkout completed successfully for user {UserId} with order {OrderId}", request.UserId, order.Id);
            return order.Id;
        }
    }
}
