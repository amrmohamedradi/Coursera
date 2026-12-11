namespace Coursera.Domain.Exceptions
{
    /// <summary>
    /// Thrown when a business rule inside the domain model is violated
    /// (e.g. adding the same course to a cart twice). The API maps it to HTTP 400
    /// instead of a generic 500. Inherits <see cref="InvalidOperationException"/>
    /// so existing callers/tests that catch that type keep working.
    /// </summary>
    public class DomainException : InvalidOperationException
    {
        public DomainException(string message) : base(message) { }
    }
}
