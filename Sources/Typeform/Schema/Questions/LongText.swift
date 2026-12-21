public struct LongText: Hashable, Codable, Sendable {
    public let description: String?

    public init(
        description: String? = nil,
    ) {
        self.description = description
    }

    func validate(_ value: String, validations: Validations?) throws(FieldValidationError) {
        let required = validations?.required ?? false

        if value.isEmpty, required {
            throw .responseInvalid
        }
    }
}
