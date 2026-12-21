import Testing
@testable import Typeform

struct MultipleChoiceTests {

    let type: Field.Kind = .multipleChoice
    let choices: [Choice] = [
        Choice(id: "abc123"),
        Choice(id: "abc456"),
        Choice(id: "abc789"),
    ]
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        var field = Field(
            type: type,
            properties: .multipleChoice(
                MultipleChoice(
                    choices: choices,
                    allowMultipleSelection: false,
                ),
            ),
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choice(Choice()))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choice(Choice(id: "xyz123")))
        }

        try field.validate(response: .choice(Choice(id: "abc789")))

        field = Field(
            type: type,
            properties: .multipleChoice(
                MultipleChoice(
                    choices: choices,
                    allowMultipleSelection: true,
                ),
            ),
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choices([]))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choices([
                Choice(id: "xyz123"),
            ]))
        }

        try field.validate(response: .choices([
            Choice(id: "abc123"),
            Choice(id: "abc456"),
        ]))
    }
}
