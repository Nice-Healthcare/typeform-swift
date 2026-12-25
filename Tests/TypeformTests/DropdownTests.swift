import Testing
@testable import Typeform

struct DropdownTests {

    let type: Field.Kind = .checkbox
    let properties: Field.Properties = .dropdown(Dropdown(
        choices: [
            Choice(
                id: "abc123",
            ),
            Choice(
                id: "abc456",
            ),
            Choice(
                id: "abc789",
            ),
        ],
    ))
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choice(Choice(id: "123abc")))
        }

        try field.validate(response: .choice(Choice(id: "abc456")))
    }
}
