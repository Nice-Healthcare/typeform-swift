public struct NetPromoterScore: Hashable, Sendable, Codable {
    public let description: String?
    public let steps: Int

    public init(
        description: String? = nil,
        steps: Int = 11,
    ) {
        self.description = description
        self.steps = steps
    }

    func validate(_ value: Int) throws(FieldValidationError) {
        if value >= steps {
            throw .responseInvalid
        }
    }
}
