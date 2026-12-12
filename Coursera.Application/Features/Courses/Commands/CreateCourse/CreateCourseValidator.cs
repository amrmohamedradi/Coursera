using FluentValidation;

namespace Coursera.Application.Features.Courses.Commands.CreateCourse
{
    public class CreateCourseValidator : AbstractValidator<CreateCourseCommand>
    {
        public CreateCourseValidator()
        {
            // Limits mirror CourseConfiguration (Name 200, Description 2000).
            RuleFor(x => x.Name).NotEmpty().MaximumLength(200);
            RuleFor(x => x.Description).NotEmpty().MaximumLength(2000);
            RuleFor(x => x.Price).GreaterThan(0);
            RuleFor(x => x.Rate).InclusiveBetween(0, 5);
            RuleFor(x => x.Level).IsInEnum();
            RuleFor(x => x.CategoryId).NotEmpty();
            RuleFor(x => x.InstructorId).NotEmpty();
            RuleFor(x => x.ImagePath).NotEmpty();
        }
    }
}
