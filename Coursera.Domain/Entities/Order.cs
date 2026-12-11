using Coursera.Domain.Common;
using System;
using System.Collections.Generic;
using System.Text;

namespace Coursera.Domain.Entities
{
    public class Order:BaseEntity
    {
        /// <summary>
        /// Single source of truth for the tax rate. The cart preview (GetCart) and the
        /// frontend both use 15%, so the order must charge the same amount the user saw.
        /// </summary>
        public const decimal TaxRate = 0.15m;

        public Guid UserId { get;private set; }
        public decimal Tax { get; private set; }
        public decimal FinalPrice { get; private set; }
        public DateTime CreatedAt { get; private set; }
        public decimal TotalPrice { get; private set; }
        public ICollection<OrderItem> Items { get; private set; } = new List<OrderItem>();


        private Order() { }
        public Order(Guid userId, IEnumerable<CartItem> cartItems)
        {
            UserId = userId;
            CreatedAt = DateTime.UtcNow;
            foreach(var item in cartItems)
            {
                Items.Add(new OrderItem(Id, item.CourseId, item.Price));
            }
                TotalPrice = Items.Sum(i => i.Price);
                Tax = TotalPrice * TaxRate; 
                FinalPrice = TotalPrice + Tax;
        }
    }
}
