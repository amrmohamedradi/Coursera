using Coursera.Domain.Entities;
using Coursera.Infrastructure.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Coursera.Infrastructure.Data.Configurations
{
    public class RefreshTokenConfiguration : IEntityTypeConfiguration<RefreshToken>
    {
        public void Configure(EntityTypeBuilder<RefreshToken> builder)
        {
            builder.HasKey(x => x.Id);

            builder.Property(x => x.Token)
                .IsRequired()
                .HasMaxLength(500);

            // Refresh requests look tokens up by value; tokens are random so must be unique.
            builder.HasIndex(x => x.Token).IsUnique();

            // Optimistic concurrency: makes refresh-token rotation atomic (see AuthService).
            builder.Property(x => x.IsRevoked).IsConcurrencyToken();

            // Wire UserId as the FK to AspNetUsers, consistent with
            // how Order and Cart reference the user in this domain.
            builder.HasOne<ApplicationUser>()
                .WithMany(u => u.RefreshTokens)
                .HasForeignKey(x => x.UserId)
                .OnDelete(DeleteBehavior.Cascade);
        }
    }
}
