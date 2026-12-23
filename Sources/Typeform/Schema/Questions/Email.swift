public struct Email: Hashable, Sendable {
    public let placeholder: String?

    public init(placeholder: String? = nil) {
        self.placeholder = placeholder
    }

    func validate(_ value: String, validations: Validations?) throws(FieldValidationError) {
        guard !value.isEmpty else {
            throw .responseInvalid
        }

        guard value.allSatisfy({ !$0.isWhitespace }) else {
            throw .responseInvalid
        }

        guard !value.contains("@@") else {
            throw .responseInvalid
        }

        guard let regex = try? Regex(#"^\S+@\S+\.\S+$"#) else {
            throw .responseInvalid
        }

        guard value.ranges(of: regex).count == 1 else {
            throw .responseInvalid
        }
    }
}

extension Email: Codable {
    enum CodingKeys: String, CodingKey {
        case placeholder = "placeholder_text"
    }
}
