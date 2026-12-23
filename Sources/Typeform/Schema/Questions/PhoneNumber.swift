public struct PhoneNumber: Hashable, Sendable {
    public let defaultCountryCode: String

    public init(defaultCountryCode: String = "US") {
        self.defaultCountryCode = defaultCountryCode
    }

    func validate(_ value: String) throws(FieldValidationError) {
        guard !value.isEmpty else {
            throw .responseInvalid
        }

        guard value.allSatisfy(\.isWholeNumber) else {
            throw .responseInvalid
        }

        #warning("US-only Implementation")
        guard let regex = try? Regex(#"^[2-9][0-9]{2}[2-9][0-9]{6}$"#) else {
            throw .responseInvalid
        }

        guard value.ranges(of: regex).count == 1 else {
            throw .responseInvalid
        }
    }
}

extension PhoneNumber: Codable {
    enum CodingKeys: String, CodingKey {
        case defaultCountryCode = "default_country_code"
    }
}
