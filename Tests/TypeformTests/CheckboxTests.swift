import Testing
@testable import Typeform

struct CheckboxTests {

    let type: Field.Kind = .checkbox
    let properties: Field.Properties = .checkbox(Checkbox())
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .bool(false))
        }

        try field.validate(response: .bool(true))
    }
}
