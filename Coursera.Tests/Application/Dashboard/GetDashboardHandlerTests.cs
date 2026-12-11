using Coursera.Application.Features.Dashboard.Queries.GetDashboard;
using Coursera.Domain.Entities;

namespace Coursera.Tests.Application.Dashboard;

public class GetDashboardHandlerTests
{
    [Fact]
    public async Task MonthlySales_Should_Sum_This_Months_Orders()
    {
        using var db = InMemoryDb.Create();
        db.Orders.Add(new Order(Guid.NewGuid(), new[] { new CartItem(Guid.NewGuid(), Guid.NewGuid(), 100) }));
        db.Orders.Add(new Order(Guid.NewGuid(), new[] { new CartItem(Guid.NewGuid(), Guid.NewGuid(), 200) }));
        await db.SaveChangesAsync();

        var result = await new GetDashboardHandler(db).Handle(new GetDashboardQuery(), CancellationToken.None);

        Assert.Equal(345m, result.MonthlySales); // (100 + 200) * 1.15
    }
}
