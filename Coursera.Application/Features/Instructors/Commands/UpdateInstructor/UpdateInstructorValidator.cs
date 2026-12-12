using FluentValidation;

namespace Coursera.Application.Features.Instructors.Commands.UpdateInstructor
{
    public class UpdateInstructorValidator : AbstractValidator<UpdateInstructorCommand>
    {
        public UpdateInstructorValidator()
        {
            RuleFor(x => x.Name).NotEmpty().MaximumLength(100);
            RuleFor(x => x.Bio).NotEmpty().MaximumLength(1000);
            RuleFor(x => x.JobTitle).IsInEnum();
            RuleFor(x => x.ImgagePath).NotEmpty();
        }
    }
}
