using System;
using System.Collections.Generic;
using System.Text;
using Microsoft.EntityFrameworkCore;
using Coursera.Domain.Entities;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
namespace Coursera.Infrastructure.Data.Configurations
{
    public class CartConfiguration : IEntityTypeConfiguration<Cart>
    {
        public void Configure(EntityTypeBuilder<Cart> builder)
        {
            builder.HasKey(c => c.Id);
            builder.Property(c => c.UserId)
                .IsRequired();
            // One cart per user. Prevents concurrent "first add to cart" requests from
            // creating two carts (GetCart/Checkout would then pick one at random).
            builder.HasIndex(c => c.UserId).IsUnique();
            builder.Property(c => c.CreatedAt)
                .IsRequired();
            builder.HasMany(c => c.Items)
                .WithOne()
                .HasForeignKey(ci => ci.CartId)
                .OnDelete(DeleteBehavior.Cascade);

        }
    }
}
