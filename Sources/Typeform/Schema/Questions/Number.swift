public struct Number: Hashable, Codable, Sendable {
    public let description: String?

    public init(
        description: String? = nil,
    ) {
        self.description = description
    }

    func validate(_ value: Int, validations: Validations?) throws(FieldValidationError) {
        if let maxValue = validations?.maxValue, value > maxValue {
            throw .responseInvalid
        }

        if let minValue = validations?.minValue, value < minValue {
            throw .responseInvalid
        }
    }
}
