import Testing
@testable import Typeform

struct ShortTextTests {

    let type: Field.Kind = .shortText
    let properties: Field.Properties = .shortText(ShortText())
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .string(""))
        }

        try field.validate(response: .string("Hello World"))
    }
}
