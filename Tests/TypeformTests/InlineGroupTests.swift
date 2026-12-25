import Testing
@testable import Typeform

struct InlineGroupTests {

    let type: Field.Kind = .inlineGroup
    let properties: Field.Properties = .inlineGroup(
        InlineGroup(
            fields: [
                Field(
                    id: "DA46FBC9",
                    ref: "DA46FBC9-D7E0-4DAF-B0ED-E17A036DFDBC",
                    type: .shortText,
                    properties: .shortText(ShortText()),
                ),
                Field(
                    id: "8F1C1503",
                    ref: "8F1C1503-3DD4-4C4A-97D0-D2B67BAE4ED6",
                    type: .phoneNumber,
                    properties: .phoneNumber(PhoneNumber()),
                ),
                Field(
                    id: "54156ECF",
                    ref: "54156ECF-E29A-4788-8659-FA9099CD1D2A",
                    type: .email,
                    properties: .email(Email()),
                ),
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

        #expect(throws: FieldValidationError.responseType) {
            try field.validate(response: .responseValueByReference([
                "DA46FBC9-D7E0-4DAF-B0ED-E17A036DFDBC": .int(4),
                "8F1C1503-3DD4-4C4A-97D0-D2B67BAE4ED6": .bool(false),
                "54156ECF-E29A-4788-8659-FA9099CD1D2A": .choices([]),
            ]))
        }

        #expect(throws: FieldValidationError.responseType) {
            try field.validate(response: .responseValueByReference([
                "DA46FBC9-D7E0-4DAF-B0ED-E17A036DFDBC": .string("Hello World"),
                "8F1C1503-3DD4-4C4A-97D0-D2B67BAE4ED6": .bool(false),
                "54156ECF-E29A-4788-8659-FA9099CD1D2A": .choices([]),
            ]))
        }

        #expect(throws: FieldValidationError.responseType) {
            try field.validate(response: .responseValueByReference([
                "DA46FBC9-D7E0-4DAF-B0ED-E17A036DFDBC": .string("Hello World"),
                "8F1C1503-3DD4-4C4A-97D0-D2B67BAE4ED6": .string("6125559870"),
                "54156ECF-E29A-4788-8659-FA9099CD1D2A": .choices([]),
            ]))
        }

        try field.validate(response: .responseValueByReference([
            "DA46FBC9-D7E0-4DAF-B0ED-E17A036DFDBC": .string("Hello World"),
            "8F1C1503-3DD4-4C4A-97D0-D2B67BAE4ED6": .string("6125559870"),
            "54156ECF-E29A-4788-8659-FA9099CD1D2A": .string("example@domain.com"),
        ]))
    }
}
