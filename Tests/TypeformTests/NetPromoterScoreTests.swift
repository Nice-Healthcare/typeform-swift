import Testing
@testable import Typeform

struct NetPromoterScoreTests {

    let type: Field.Kind = .netPromoterScore
    let properties: Field.Properties = .netPromoterScore(NetPromoterScore())
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(100))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(11))
        }

        try field.validate(response: .int(0))
        try field.validate(response: .int(6))
        try field.validate(response: .int(10))
    }
}
