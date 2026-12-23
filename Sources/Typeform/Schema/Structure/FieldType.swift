public enum FieldType: String, Sendable, Codable, CaseIterable {
    case checkbox
    case date
    case dropdown
    case email
    case fileUpload = "file_upload"
    case group
    case inlineGroup = "inline_group"
    case legal
    case longText = "long_text"
    case matrix
    case multipleChoice = "multiple_choice"
    case netPromoterScore = "nps"
    case number
    case opinionScale = "opinion_scale"
    case pictureChoice = "picture_choice"
    case phoneNumber = "phone_number"
    case ranking
    case rating
    case shortText = "short_text"
    case statement
    case website
    case yesNo = "yes_no"
}

public extension FieldType {
    @available(*, deprecated, renamed: "fileUpload")
    static let file_upload: Self = .fileUpload
    @available(*, deprecated, renamed: "longText")
    static let long_text: Self = .longText
    @available(*, deprecated, renamed: "multipleChoice")
    static let multiple_choice: Self = .multipleChoice
    @available(*, deprecated, renamed: "opinionScale")
    static let opinion_scale: Self = .opinionScale
    @available(*, deprecated, renamed: "shortText")
    static let short_text: Self = .shortText
    @available(*, deprecated, renamed: "yesNo")
    static let yes_no: Self = .yesNo
}
