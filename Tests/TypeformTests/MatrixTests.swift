import Testing
@testable import Typeform

struct MatrixTests {

    let type: Field.Kind = .matrix
    let required = Validations(required: true)
    let single: [Field] = [
        Field(
            id: "357444F8",
            ref: "357444F8-B2DD-4A5A-B290-7883A973E958",
            type: .multipleChoice,
            properties: .multipleChoice(
                MultipleChoice(
                    choices: [
                        Choice(id: "abc123"),
                        Choice(id: "abc456"),
                    ],
                ),
            ),
        ),
        Field(
            id: "980DE319",
            ref: "980DE319-8AC2-4370-B394-F7F9336B80BB",
            type: .multipleChoice,
            properties: .multipleChoice(
                MultipleChoice(
                    choices: [
                        Choice(id: "xyz123"),
                        Choice(id: "xyz456"),
                    ],
                ),
            ),
        ),
    ]
    let multiple: [Field] = [
        Field(
            id: "357444F8",
            ref: "357444F8-B2DD-4A5A-B290-7883A973E958",
            type: .multipleChoice,
            properties: .multipleChoice(
                MultipleChoice(
                    choices: [
                        Choice(id: "abc123"),
                        Choice(id: "abc456"),
                    ],
                    allowMultipleSelection: true,
                ),
            ),
        ),
        Field(
            id: "980DE319",
            ref: "980DE319-8AC2-4370-B394-F7F9336B80BB",
            type: .multipleChoice,
            properties: .multipleChoice(
                MultipleChoice(
                    choices: [
                        Choice(id: "xyz123"),
                        Choice(id: "xyz456"),
                    ],
                    allowMultipleSelection: true,
                ),
            ),
        ),
    ]

    @Test func `Response Validation`() throws {
        var field = Field(
            type: type,
            properties: .matrix(Matrix(fields: single)),
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choicesByReference([
                "357444F8-B2DD-4A5A-B290-7883A973E958": [],
            ]))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choicesByReference([
                "357444F8-B2DD-4A5A-B290-7883A973E958": [
                    Choice(id: "xyz123"),
                ],
            ]))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choicesByReference([
                "357444F8-B2DD-4A5A-B290-7883A973E958": [
                    Choice(id: "abc123"),
                    Choice(id: "abc456"),
                ],
            ]))
        }

        try field.validate(response: .choicesByReference([
            "357444F8-B2DD-4A5A-B290-7883A973E958": [Choice(id: "abc456")],
            "980DE319-8AC2-4370-B394-F7F9336B80BB": [Choice(id: "xyz123")],
        ]))

        field = Field(
            type: type,
            properties: .matrix(Matrix(fields: multiple)),
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choicesByReference([
                "357444F8-B2DD-4A5A-B290-7883A973E958": [],
            ]))
        }

        try field.validate(response: .choicesByReference([
            "357444F8-B2DD-4A5A-B290-7883A973E958": [
                Choice(id: "abc123"),
                Choice(id: "abc456"),
            ],
            "980DE319-8AC2-4370-B394-F7F9336B80BB": [
                Choice(id: "xyz123"),
                Choice(id: "xyz456"),
            ],
        ]))
    }
}
