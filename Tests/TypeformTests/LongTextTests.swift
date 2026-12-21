import Testing
@testable import Typeform

struct LongTextTests {

    let type: Field.Kind = .longText
    let properties: Field.Properties = .longText(LongText())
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
