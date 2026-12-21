import Testing
@testable import Typeform

struct YesNoTests {

    let type: Field.Kind = .yesNo
    let properties: Field.Properties = .yesNo(YesNo())
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        try field.validate(response: .bool(false))
        try field.validate(response: .bool(true))
    }
}
