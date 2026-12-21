import Testing
@testable import Typeform

struct LegalTests {

    let type: Field.Kind = .legal
    let properties: Field.Properties = .legal(Legal())
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        try field.validate(response: .bool(true))
        try field.validate(response: .bool(false))
    }
}
