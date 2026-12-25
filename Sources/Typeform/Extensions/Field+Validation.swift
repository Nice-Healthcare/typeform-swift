#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

public extension Field {
    func validate(response: ResponseValue? = nil) throws(FieldValidationError) {
        let required = validations?.required ?? false

        guard let response else {
            if required {
                throw .responseRequired
            }

            return
        }

        switch properties {
        case .checkbox(let checkbox):
            guard case .bool(let value) = response else {
                throw .responseType
            }

            try checkbox.validate(value, validations: validations)
        case .date(let dateStamp):
            guard case .date(let value) = response else {
                throw .responseType
            }

            try dateStamp.validate(value, validations: validations)
        case .dropdown(let dropdown):
            guard case .choice(let choice) = response else {
                throw .responseType
            }

            try dropdown.validate(choice, validations: validations)
        case .email(let email):
            guard case .string(let value) = response else {
                throw .responseType
            }

            try email.validate(value, validations: validations)
        case .fileUpload:
            guard case .upload = response else {
                throw .responseType
            }
        case .group:
            throw .responseUnexpected
        case .inlineGroup(let inlineGroup):
            guard case .responseValueByReference(let value) = response else {
                throw .responseType
            }

            try inlineGroup.validate(value)
        case .legal:
            guard case .bool = response else {
                throw .responseType
            }
        case .longText(let longText):
            guard case .string(let value) = response else {
                throw .responseType
            }

            try longText.validate(value, validations: validations)
        case .matrix(let matrix):
            guard case .choicesByReference(let value) = response else {
                throw .responseType
            }

            try matrix.validate(value)
        case .multipleChoice(let multipleChoice):
            // WARNING - This matches the expectations of Nice Healthcare usage, but should
            // probably be a `.choices` response type with a single element.
            if multipleChoice.allowMultipleSelection {
                guard case .choices(let value) = response else {
                    throw .responseType
                }

                try multipleChoice.validate(value, validations: validations)
            } else {
                guard case .choice(let value) = response else {
                    throw .responseType
                }

                try multipleChoice.validate([value], validations: validations)
            }
        case .netPromoterScore(let netPromoterScore):
            guard case .int(let value) = response else {
                throw .responseType
            }

            try netPromoterScore.validate(value)
        case .number(let number):
            guard case .int(let value) = response else {
                throw .responseType
            }

            try number.validate(value, validations: validations)
        case .opinionScale(let opinionScale):
            guard case .int(let value) = response else {
                throw .responseType
            }

            try opinionScale.validate(value)
        case .phoneNumber(let phoneNumber):
            guard case .string(let value) = response else {
                throw .responseType
            }

            try phoneNumber.validate(value)
        case .pictureChoice(let pictureChoice):
            guard case .choices(let value) = response else {
                throw .responseType
            }

            try pictureChoice.validate(value, validations: validations)
        case .ranking(let ranking):
            guard case .choices(let value) = response else {
                throw .responseType
            }

            try ranking.validate(value)
        case .rating(let rating):
            guard case .int(let value) = response else {
                throw .responseType
            }

            try rating.validate(value)
        case .shortText(let shortText):
            guard case .string(let value) = response else {
                throw .responseType
            }

            try shortText.validate(value, validations: validations)
        case .statement:
            throw .responseUnexpected
        case .website(let website):
            guard case .string(let value) = response else {
                throw .responseType
            }

            try website.validate(value, validations: validations)
        case .yesNo:
            guard case .bool = response else {
                throw .responseType
            }
        }
    }
}
