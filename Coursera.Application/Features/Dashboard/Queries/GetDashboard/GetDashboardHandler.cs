using Coursera.Application.Common.DTOs;
using Coursera.Application.Common.Interfaces;
using MediatR;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Text;

namespace Coursera.Application.Features.Dashboard.Queries.GetDashboard
{
    public class GetDashboardHandler : IRequestHandler<GetDashboardQuery,DashboardDto>
    {
        private readonly IApplicationDbContext _context;
        public GetDashboardHandler(IApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<DashboardDto> Handle(GetDashboardQuery request, CancellationToken cancellationToken)
        {
            var coursesCount = await _context.Courses.CountAsync(cancellationToken);
            var categoriesCount = await _context.Categories.CountAsync(cancellationToken);
            var instructorsCount = await _context.Instructors.CountAsync(cancellationToken);
            var now = DateTime.UtcNow;
            var startOfMonth = new DateTime(now.Year, now.Month, 1, 0, 0, 0, DateTimeKind.Utc);
            // Was hard-coded to 0 — now the real revenue for the current month.
            var monthlySales = await _context.Orders
                .Where(o => o.CreatedAt >= startOfMonth)
                .SumAsync(o => o.FinalPrice, cancellationToken);

            return new DashboardDto
            {
                CoursesCount = coursesCount,
                CategoriesCount = categoriesCount,
                InstructorsCount = instructorsCount,
                MonthlySales = monthlySales
            };
        }
    }
}
