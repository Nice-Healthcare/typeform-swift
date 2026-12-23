public enum FieldValidationError: Error, Equatable {
    /// The response was of the correct type, but vlidation rules were not met.
    case responseInvalid
    /// The field is required and a response was not given.
    case responseRequired
    /// The response type does not match the expectations.
    case responseType
    /// The element represents a 'group' container or statement and should not have a response value.
    case responseUnexpected
    /// A validation condition could not be parsed
    case validationParsing
}
