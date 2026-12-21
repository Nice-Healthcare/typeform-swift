import Testing
@testable import Typeform

struct PhoneNumberTests {

    let type: Field.Kind = .phoneNumber
    let properties: Field.Properties = .phoneNumber(PhoneNumber())
    let required = Validations(required: true)

    @Test(arguments: [
        "",
        " ",
        "0.1",
        "0123456789",
        "1111111111",
        "2341234567",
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

        try field.validate(response: .string("6125558888"))
    }
}
