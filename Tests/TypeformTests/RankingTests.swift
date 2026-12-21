import Testing
@testable import Typeform

struct RankingTests {

    let type: Field.Kind = .ranking
    let properties: Field.Properties = .ranking(
        Ranking(
            choices: [
                Choice(id: "abc123"),
                Choice(id: "abc456"),
                Choice(id: "abc789"),
            ],
        ),
    )
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choices([]))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choices([
                Choice(id: "abc789"),
                Choice(id: "abc123"),
                Choice(id: "abc456"),
                Choice(id: "abc789"),
            ]))
        }

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .choices([
                Choice(id: "abc123"),
                Choice(id: "abc456"),
                Choice(id: "xyz789"),
            ]))
        }

        try field.validate(response: .choices([
            Choice(id: "abc789"),
            Choice(id: "abc123"),
            Choice(id: "abc456"),
        ]))
    }
}
