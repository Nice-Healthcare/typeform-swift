import Testing
@testable import Typeform

struct PictureChoiceTests {

    let type: Field.Kind = .pictureChoice
    let choices: [Choice] = [
        Choice(id: "abc123"),
        Choice(id: "abc456"),
        Choice(id: "abc789"),
    ]
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        var field = Field(
            type: type,
            properties: .pictureChoice(
                PictureChoice(
                    choices: choices,
                    allowMultipleSelection: false,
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
            Choice(id: "abc789"),
        ]))

        field = Field(
            type: type,
            properties: .pictureChoice(
                PictureChoice(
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
