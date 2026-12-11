using Coursera.Application.Common.Interfaces;
using Coursera.Domain.Entities;
using Coursera.Application.Common.Exceptions;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using System;
using System.Collections.Generic;
using System.Text;

namespace Coursera.Application.Features.Courses.Commands.CreateCourse
{
    public class CreateCourseHandler : IRequestHandler<CreateCourseCommand,Guid>
    {
        private readonly IApplicationDbContext _context;
        private readonly ILogger<CreateCourseHandler> _logger;

        public CreateCourseHandler(IApplicationDbContext context, ILogger<CreateCourseHandler> logger)
        {
            _context = context;
            _logger = logger;
        }

        public async Task<Guid> Handle(CreateCourseCommand request, CancellationToken cancellationToken)
        {
            _logger.LogInformation("Creating course{CourseName}", request.Name);

            if (!await _context.Categories.AnyAsync(c => c.Id == request.CategoryId, cancellationToken))
                throw new NotFoundException("Category not found");
            if (!await _context.Instructors.AnyAsync(i => i.Id == request.InstructorId, cancellationToken))
                throw new NotFoundException("Instructor not found");
            var course = new Course(request.Name, request.Description, request.Price, request.Level, request.ImagePath, request.CategoryId, request.InstructorId);
            // The rating sent by the admin used to be silently dropped (always 0).
            course.UpdateRating(request.Rate);
             _context.Courses.Add(course);
            await _context.SaveChangesAsync(cancellationToken);
            _logger.LogInformation("Course {CourseName} created successfully", request.Name);

            return course.Id;
        }
    }
}
