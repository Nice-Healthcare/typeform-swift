import Testing
@testable import Typeform

struct WebsiteTests {

    let type: Field.Kind = .website
    let properties: Field.Properties = .website(Website())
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

        try field.validate(response: .string("https://nice.healthcare"))
    }
}
