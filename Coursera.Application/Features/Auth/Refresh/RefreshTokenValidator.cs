using FluentValidation;

namespace Coursera.Application.Features.Auth.Refresh
{
    public class RefreshTokenValidator : AbstractValidator<RefreshTokenCommand>
    {
        public RefreshTokenValidator()
        {
            RuleFor(x => x.Email).NotEmpty();
            RuleFor(x => x.RefreshToken).NotEmpty();
        }
    }
}
