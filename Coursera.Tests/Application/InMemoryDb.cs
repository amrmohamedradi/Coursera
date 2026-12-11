using Coursera.Infrastructure.Data;
using Microsoft.EntityFrameworkCore;

namespace Coursera.Tests.Application;

internal static class InMemoryDb
{
    public static ApplicationDbContext Create() =>
        new(new DbContextOptionsBuilder<ApplicationDbContext>()
            .UseInMemoryDatabase(Guid.NewGuid().ToString())
            .Options);
}
