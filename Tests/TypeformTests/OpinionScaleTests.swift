import Testing
@testable import Typeform

struct OpinionScaleTests {

    let type: Field.Kind = .opinionScale
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        var field = Field(
            type: type,
            properties: .opinionScale(OpinionScale(steps: 5, startAtOne: false)),
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(-1))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(5))
        }

        try field.validate(response: .int(0))
        try field.validate(response: .int(4))

        field = Field(
            type: type,
            properties: .opinionScale(OpinionScale(steps: 5, startAtOne: true)),
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(0))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .int(6))
        }

        try field.validate(response: .int(1))
        try field.validate(response: .int(5))
    }
}
