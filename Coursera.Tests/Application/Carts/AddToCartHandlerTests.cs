using Coursera.Application.Common.Exceptions;
using Coursera.Application.Features.Carts.Commands.AddToCart;
using Coursera.Domain.Entities;
using Coursera.Domain.Enums;
using Coursera.Domain.Exceptions;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging.Abstractions;

namespace Coursera.Tests.Application.Carts;

public class AddToCartHandlerTests
{
    private static Course NewCourse(decimal price = 50) =>
        new("Course", "Desc", price, Level.Beginner, "img.png", Guid.NewGuid(), Guid.NewGuid());

    [Fact]
    public async Task Should_Create_Cart_And_Add_Course_With_Current_Price()
    {
        using var db = InMemoryDb.Create();
        var course = NewCourse(80);
        db.Courses.Add(course);
        await db.SaveChangesAsync();
        var userId = Guid.NewGuid();

        await new AddToCartHandler(db, NullLogger<AddToCartHandler>.Instance)
            .Handle(new AddToCartCommand(course.Id, userId), CancellationToken.None);

        var cart = await db.Carts.Include(c => c.Items).SingleAsync(c => c.UserId == userId);
        Assert.Single(cart.Items);
        Assert.Equal(80, cart.Items.First().Price);
    }

    [Fact]
    public async Task Should_Throw_NotFound_For_Unknown_Course_And_Not_Create_Empty_Cart()
    {
        using var db = InMemoryDb.Create();
        var userId = Guid.NewGuid();

        await Assert.ThrowsAsync<NotFoundException>(() =>
            new AddToCartHandler(db, NullLogger<AddToCartHandler>.Instance)
                .Handle(new AddToCartCommand(Guid.NewGuid(), userId), CancellationToken.None));

        Assert.False(await db.Carts.AnyAsync());
    }

    [Fact]
    public async Task Should_Reject_Course_The_User_Already_Owns()
    {
        using var db = InMemoryDb.Create();
        var course = NewCourse();
        var userId = Guid.NewGuid();
        db.Courses.Add(course);
        db.Orders.Add(new Order(userId, new[] { new CartItem(Guid.NewGuid(), course.Id, course.Price) }));
        await db.SaveChangesAsync();

        await Assert.ThrowsAsync<ConflictException>(() =>
            new AddToCartHandler(db, NullLogger<AddToCartHandler>.Instance)
                .Handle(new AddToCartCommand(course.Id, userId), CancellationToken.None));
    }

    [Fact]
    public async Task Should_Throw_DomainException_When_Course_Already_In_Cart()
    {
        using var db = InMemoryDb.Create();
        var course = NewCourse();
        db.Courses.Add(course);
        await db.SaveChangesAsync();
        var userId = Guid.NewGuid();
        var handler = new AddToCartHandler(db, NullLogger<AddToCartHandler>.Instance);

        await handler.Handle(new AddToCartCommand(course.Id, userId), CancellationToken.None);

        await Assert.ThrowsAsync<DomainException>(() =>
            handler.Handle(new AddToCartCommand(course.Id, userId), CancellationToken.None));
    }
}
