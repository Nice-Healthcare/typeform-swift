import Testing
@testable import Typeform

struct RatingTests {

    let type: Field.Kind = .rating
    let properties: Field.Properties = .rating(Rating(steps: 4))
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(5))
        }

        try field.validate(response: .int(0))
        try field.validate(response: .int(2))
        try field.validate(response: .int(4))
    }
}
