import Testing
@testable import Typeform

struct FileUploadTests {

    let type: Field.Kind = .fileUpload
    let properties: Field.Properties = .fileUpload(FileUpload())
    let required = Validations(required: true)

    @Test func `Response Validation`() throws {
        let field = Field(
            type: type,
            properties: properties,
            validations: required,
        )

        try field.validate(response: .upload(Upload()))
    }
}
