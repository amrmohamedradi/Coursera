using FluentValidation;

namespace Coursera.Application.Features.Instructors.Commands.CreateInstructor
{
    public class CreateInstructorValifator : AbstractValidator<CreateInstructorCommand>
    {
        public CreateInstructorValifator()
        {
            RuleFor(x => x.Name).NotEmpty().MaximumLength(100);
            // Was 100 while the DB column allows 1000 — real bios were rejected.
            RuleFor(x => x.Bio).NotEmpty().MaximumLength(1000);
            RuleFor(x => x.JobTitle).IsInEnum();
            RuleFor(x => x.ImgagePath).NotEmpty();
        }
    }
}
