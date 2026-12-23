#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

public struct DateStamp: Hashable, Codable, Sendable {

    public enum Separator: String, Sendable, Codable {
        case forwardSlash = "/"
        case dash = "-"
        case period = "."
    }

    public enum Structure: String, Sendable, Codable {
        case monthDayYear = "MMDDYYYY"
        case dayMonthYear = "DDMMYYYY"
        case yearMonthDay = "YYYYMMDD"
    }

    public let separator: Separator
    public let structure: Structure
    public let description: String?

    public init(
        separator: Separator = .forwardSlash,
        structure: Structure = .monthDayYear,
        description: String? = nil,
    ) {
        self.separator = separator
        self.structure = structure
        self.description = description
    }

    @available(*, deprecated)
    public init(
        separator: String,
        structure: String,
        description: String?,
    ) {
        self.separator = Separator(rawValue: separator) ?? .forwardSlash
        self.structure = Structure(rawValue: structure) ?? .monthDayYear
        self.description = description
    }

    func validate(_ value: Date, validations: Validations?) throws(FieldValidationError) {
        let minDate: Date?
        let maxDate: Date?

        do {
            minDate = try validations?.minDate
            maxDate = try validations?.maxDate
        } catch {
            throw .validationParsing
        }

        if let minDate, value < minDate {
            throw .responseInvalid
        }

        if let maxDate, value > maxDate {
            throw .responseInvalid
        }
    }
}
