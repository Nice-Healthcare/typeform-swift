#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif
import Testing
@testable import Typeform

struct FieldValidationTests {

    let required = Validations(required: true)
    let notRequired = Validations(required: false)

    /// Verify that fields representing a 'field container' (group/inlineGroup) or statement
    /// should not have a response.
    @Test func `Response Unexpected Validation`() throws {
        var field = Field(
            type: .group,
            properties: .group(Group()),
        )

        #expect(throws: FieldValidationError.responseUnexpected) {
            try field.validate(response: .bool(true))
        }

        field = Field(
            type: .inlineGroup,
            properties: .inlineGroup(InlineGroup()),
        )

        #expect(throws: FieldValidationError.responseUnexpected) {
            try field.validate(response: .bool(true))
        }

        field = Field(
            type: .statement,
            properties: .statement(Statement()),
        )

        #expect(throws: FieldValidationError.responseUnexpected) {
            try field.validate(response: .bool(true))
        }
    }

    /// Verify that `nil` response values are checked for requirement.
    @Test(arguments: [
        (FieldType.checkbox, Field.Properties.checkbox(Checkbox())),
        (.date, .date(DateStamp())),
        (.dropdown, .dropdown(Dropdown())),
        (.email, .email(Email())),
        (.fileUpload, .fileUpload(FileUpload())),
        (.legal, .legal(Legal())),
        (.longText, .longText(LongText())),
        (.matrix, .matrix(Matrix())),
        (.multipleChoice, .multipleChoice(MultipleChoice())),
        (.netPromoterScore, .netPromoterScore(NetPromoterScore())),
        (.number, .number(Number())),
        (.opinionScale, .opinionScale(OpinionScale())),
        (.phoneNumber, .phoneNumber(PhoneNumber())),
        (.pictureChoice, .pictureChoice(PictureChoice())),
        (.ranking, .ranking(Ranking())),
        (.rating, .rating(Rating())),
        (.shortText, .shortText(ShortText())),
        (.website, .website(Website())),
        (.yesNo, .yesNo(YesNo())),
    ])
    func `Nil Response Validation`(_ type: Field.Kind, _ properties: Field.Properties) throws {
        var field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        #expect(throws: FieldValidationError.responseRequired) {
            try field.validate(response: nil)
        }

        field = Field(
            type: type,
            properties: properties,
            validations: notRequired,
        )

        try field.validate(response: nil)
    }

    /// Verify that unexpected response types are rejected.
    @Test(arguments: [
        (FieldType.checkbox, Field.Properties.checkbox(Checkbox()), ResponseValue.int(42)),
        (.date, .date(DateStamp()), .string("")),
        (.dropdown, .dropdown(Dropdown()), .bool(true)),
        (.email, .email(Email()), .choice(Choice())),
        (.fileUpload, .fileUpload(FileUpload()), .choicesByReference([:])),
        (.legal, .legal(Legal()), .string("")),
        (.longText, .longText(LongText()), .date(Date())),
        (.matrix, .matrix(Matrix()), .int(12)),
        (.multipleChoice, .multipleChoice(MultipleChoice()), .bool(false)),
        (.netPromoterScore, .netPromoterScore(NetPromoterScore()), .string("")),
        (.number, .number(Number()), .responseValueByReference([:])),
        (.opinionScale, .opinionScale(OpinionScale()), .choices([])),
        (.phoneNumber, .phoneNumber(PhoneNumber()), .int(47)),
        (.pictureChoice, .pictureChoice(PictureChoice()), .string("")),
        (.ranking, .ranking(Ranking()), .date(Date())),
        (.rating, .rating(Rating()), .upload(Upload())),
        (.shortText, .shortText(ShortText()), .choices([])),
        (.website, .website(Website()), .int(4)),
        (.yesNo, .yesNo(YesNo()), .int(0)),
    ])
    func `Mismatched Response Validation`(
        _ type: Field.Kind,
        _ properties: Field.Properties,
        _ responseValue: ResponseValue,
    ) throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: notRequired,
        )

        #expect(throws: FieldValidationError.responseType) {
            try field.validate(response: responseValue)
        }
    }
}
