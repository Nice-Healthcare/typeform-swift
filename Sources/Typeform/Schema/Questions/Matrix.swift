public struct Matrix: FieldContainer, Hashable, Sendable, Codable {

    public struct Iteration: Identifiable {
        public let id: Field.ID
        public let ref: Reference
        public let title: String
        public let question: MultipleChoice
    }

    public let fields: [Field]

    public init(
        fields: [Field] = [],
    ) {
        self.fields = fields
    }

    public var questions: [Iteration] {
        fields.reduce(into: [Iteration]()) { partialResult, field in
            guard case .multipleChoice(let multipleChoice) = field.properties else {
                return
            }

            partialResult.append(
                Iteration(
                    id: field.id,
                    ref: field.ref,
                    title: field.title,
                    question: multipleChoice,
                ),
            )
        }
    }

    public var columns: [String] {
        guard case .multipleChoice(let multipleChoice) = fields.first?.properties else {
            return []
        }

        return multipleChoice.choices.map(\.label)
    }

    public var rows: [String] {
        questions.map(\.title)
    }

    public var allowMultipleSelections: Bool {
        guard case .multipleChoice(let multipleChoice) = fields.first?.properties else {
            return false
        }

        return multipleChoice.allowMultipleSelection
    }

    @available(*, deprecated, renamed: "allowMultipleSelections")
    public var allow_multiple_selections: Bool {
        allowMultipleSelections
    }

    public var validations: Validations? {
        fields.first?.validations
    }

    func validate(_ value: [Reference: [Choice]]) throws(FieldValidationError) {
        if allowMultipleSelections {
            if value.values.contains(where: \.isEmpty) {
                throw .responseInvalid
            }
        } else {
            if value.values.contains(where: { $0.count != 1 }) {
                throw .responseInvalid
            }
        }

        for (key, choices) in value {
            guard let field = fields.first(where: { $0.ref == key }) else {
                throw .responseInvalid
            }

            guard case .multipleChoice(let multipleChoice) = field.properties else {
                throw .responseInvalid
            }

            for choice in choices {
                guard multipleChoice.choices.map(\.id).contains(choice.id) else {
                    throw .responseInvalid
                }
            }
        }
    }
}
