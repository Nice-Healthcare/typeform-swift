public enum FormValidationError: Error, Equatable {
    /// Validation errors for specific fields
    case fieldValidation(errors: [Reference: FieldValidationError])
    /// The field reference was not found.
    case invalidReference
}
