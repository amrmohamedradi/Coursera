namespace Coursera.Application.Common.Exceptions
{
    /// <summary>
    /// The request conflicts with the current state of a resource
    /// (e.g. buying a course the user already owns). Mapped to HTTP 409.
    /// </summary>
    public class ConflictException : Exception
    {
        public ConflictException(string message) : base(message) { }
    }
}
