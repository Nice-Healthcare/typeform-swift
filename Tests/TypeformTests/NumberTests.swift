import Testing
@testable import Typeform

struct NumberTests {

    let type: Field.Kind = .number
    let properties: Field.Properties = .number(Number())
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        var field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        try field.validate(response: .int(0))
        try field.validate(response: .int(47))

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                maxValue: 20,
                minValue: 10,
            ),
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(5))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(25))
        }

        try field.validate(response: .int(15))
    }
}
