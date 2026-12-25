public struct InlineGroup: FieldContainer, Hashable, Sendable, Codable {
    public let description: String?
    public let fields: [Field]

    public init(
        description: String? = nil,
        fields: [Field] = [],
    ) {
        self.description = description
        self.fields = fields
    }

    func validate(_ value: [Reference: ResponseValue]) throws(FieldValidationError) {
        for field in fields {
            let required = field.validations?.required ?? false

            guard let response = value[field.ref] else {
                if required {
                    throw .responseRequired
                }

                return
            }

            switch field.properties {
            case .email(let email):
                guard case .string(let value) = response else {
                    throw .responseType
                }

                try email.validate(value, validations: field.validations)
            case .phoneNumber(let phoneNumber):
                guard case .string(let value) = response else {
                    throw .responseType
                }

                try phoneNumber.validate(value)
            case .shortText(let shortText):
                guard case .string(let value) = response else {
                    throw .responseType
                }

                try shortText.validate(value, validations: field.validations)
            default:
                throw .responseType
            }
        }
    }
}
