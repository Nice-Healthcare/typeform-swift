public struct Checkbox: Hashable, Sendable, Codable {
    public let description: String?
    public let choices: [Choice]

    public init(
        description: String? = nil,
        choices: [Choice] = [],
    ) {
        self.description = description
        self.choices = choices
    }

    func validate(_ value: Bool, validations: Validations?) throws(FieldValidationError) {
        let required = validations?.required ?? false

        // Checkbox, when required, must have a `true` value
        guard value, required else {
            throw .responseInvalid
        }
    }
}
