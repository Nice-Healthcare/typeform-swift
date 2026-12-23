import Testing
@testable import Typeform

struct EmailTests {

    let type: Field.Kind = .email
    let properties: Field.Properties = .email(Email())
    let required = Validations(required: true)

    @Test(arguments: [
        "",
        " ",
        "@@",
        "testemail.com",
        "test@email",
    ])
    func `Response Validation`(value: String) throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .string(value))
        }

        try field.validate(response: .string("test@domain.com"))
    }
}
