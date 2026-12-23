public extension Form {
    func validate(responses: Responses) throws(FormValidationError) {
        var validationErrors: [Reference: FieldValidationError] = [:]

        for (reference, response) in responses {
            guard let field = field(withRef: reference) else {
                throw .invalidReference
            }

            do {
                try field.validate(response: response)
            } catch {
                validationErrors[reference] = error
            }
        }

        guard validationErrors.isEmpty else {
            throw .fieldValidation(errors: validationErrors)
        }
    }
}
