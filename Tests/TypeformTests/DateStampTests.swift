#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif
import Testing
@testable import Typeform

struct DateStampTests {

    let type: Field.Kind = .date
    let properties: Field.Properties = .date(DateStamp())

    @Test func `Response Validation`() throws {
        var field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: "",
            ),
        )

        #expect(throws: FieldValidationError.validationParsing) {
            try field.validate(response: .date(Date()))
        }

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: "today",
                dateMax: "",
            ),
        )

        #expect(throws: FieldValidationError.validationParsing) {
            try field.validate(response: .date(Date()))
        }

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: "",
                dateMax: "today",
            ),
        )

        #expect(throws: FieldValidationError.validationParsing) {
            try field.validate(response: .date(Date()))
        }

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: "today",
                dateMax: "2040-01-31",
            ),
        )

        try field.validate(response: .date(Date()))

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: "today",
                dateMax: nil,
            ),
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .date(Date(timeIntervalSinceNow: -86400)))
        }

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: nil,
                dateMax: "today",
            ),
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .date(Date(timeIntervalSinceNow: 86400)))
        }

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: nil,
                dateMax: "2026-01-31",
            ),
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .date(Date()))
        }

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: "2040-01-31",
                dateMax: nil,
            ),
        )

        #expect(throws: FieldValidationError.responseInvalid) {
            try field.validate(response: .date(Date()))
        }

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: "today",
                dateMax: "today",
            ),
        )

        try field.validate(response: .date(Date()))

        field = Field(
            type: type,
            properties: properties,
            validations: Validations(
                required: true,
                dateMin: "2026-01-01",
                dateMax: "2046-12-31",
            ),
        )

        try field.validate(response: .date(Date()))
    }
}
