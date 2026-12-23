import Foundation
import Testing
@testable import Typeform
import TypeformPreview

struct ResponsesTests {

    private let form: Typeform.Form
    private let visitReason = Reference(uuidString: "aea7a268-64d4-4f16-920a-b9afe317e3b6")!
    private let visitChoice = Choice(
        id: "Sx6ZqqmkAHOI",
        ref: Reference(uuidString: "4f6732f3-d3b6-4c83-9c3e-a4945a004507")!,
        label: "An update or follow-up on how you are feeling regarding an illness or injury that was discussed with a Specialty medical provider",
    )

    init() throws {
        form = try Bundle.typeformPreview.decode(Typeform.Form.self, forResource: "MedicalIntake23")
    }

    /// Verify `Reference` encoding
    ///
    /// - note: The double quote is correct; JSON fragment.
    @Test func referenceEncoding() throws {
        let data = try TypeformTests.encoder.encode(visitReason)
        let value = String(decoding: data, as: UTF8.self)
        #expect(value == #""aea7a268-64d4-4f16-920a-b9afe317e3b6""#)
    }

    @Test func validVisitReasonResponses() throws {
        let responses: Responses = [
            visitReason: .choice(visitChoice),
        ]
        try form.validate(responses: responses)
    }

    @Test func invalidVisitReasonResponses() {
        let responses: Responses = [
            visitReason: .choices([visitChoice]),
        ]

        let expectedError: FormValidationError = .fieldValidation(errors: [
            visitReason: .responseType,
        ])

        #expect(throws: expectedError) {
            try form.validate(responses: responses)
        }
    }

    @Test func validResponseValueTypes() throws {
        let responses: Responses = [
            .date: .date(Date()),
            .dropdown: .choice(Choice(
                id: "ldKPFbddlh0g",
            )),
            .longText: .string("something"),
            .multipleChoice_Many: .choices([]),
            .multipleChoice_One: .choice(Choice(id: "asYJnYWEYspY")),
            .number: .int(0),
            .rating: .int(0),
            .shortText: .string("here"),
            .yesNo: .bool(false),
        ]
        try form.validate(responses: responses)
    }

    @Test func invalidResponseValueTypes() {
        let responses: Responses = [
            .date: .choice(Choice()),
            .dropdown: .date(Date()),
            .longText: .choice(Choice()),
            .multipleChoice_Many: .string(""),
            .multipleChoice_One: .choices([]),
            .number: .string(""),
            .rating: .bool(false),
            .shortText: .int(0),
            .yesNo: .int(0),
        ]

        let expectedError: FormValidationError = .fieldValidation(errors: [
            .date: .responseType,
            .dropdown: .responseType,
            .longText: .responseType,
            .multipleChoice_Many: .responseType,
            .multipleChoice_One: .responseType,
            .number: .responseType,
            .rating: .responseType,
            .shortText: .responseType,
            .yesNo: .responseType,
        ])

        #expect(throws: expectedError) {
            try form.validate(responses: responses)
        }
    }

    @Test func defaultResponseValueEncoding() throws {
        let responses: Responses = [
            "one": .int(6),
            "two": .choice(
                Choice(
                    id: "s83hchg83",
                    ref: "sex-at-birth",
                    label: "Female",
                ),
            ),
            "three": .string("Hello"),
        ]

        let data = try TypeformTests.prettyEncoder.encode(responses.encodableDictionary)
        let json = String(decoding: data, as: UTF8.self)
        #expect(json == """
        {
          "one" : {
            "int" : 6
          },
          "three" : {
            "string" : "Hello"
          },
          "two" : {
            "choice" : {
              "id" : "s83hchg83",
              "label" : "Female",
              "ref" : "sex-at-birth"
            }
          }
        }
        """)
    }

    @Test func defaultResponseValueDecoding() throws {
        let dateComponents = DateComponents(
            calendar: Calendar(identifier: .gregorian),
            timeZone: TimeZone(identifier: "America/Chicago"),
            year: 2025,
            month: 6,
            day: 10,
            hour: 13,
            minute: 27,
            second: 00,
        )
        let date = try #require(dateComponents.date)

        let json = """
        {
          "553D6E8C-5562-4A7B-89AF-9C8428428197": {
            "bool" : false
          },
          "alpha" : {
            "choice" : {
              "id" : "something",
              "label" : "Battlestar",
              "ref" : "70675439-3BA3-44F9-8807-949A5375ACEC"
            }
          },
          "beta" : {
            "date" : "2025-06-10T13:27:00-05:00"
          }
        }
        """
        let data = try #require(json.data(using: .utf8))
        let responses = try TypeformTests.decoder.decodeResponses(from: data)
        #expect(try responses == [
            .uuid(#require(UUID(uuidString: "553D6E8C-5562-4A7B-89AF-9C8428428197"))): .bool(false),
            "alpha": .choice(
                Choice(
                    id: "something",
                    ref: .uuid(#require(UUID(uuidString: "70675439-3BA3-44F9-8807-949A5375ACEC"))),
                    label: "Battlestar",
                ),
            ),
            "beta": .date(date),
        ])
    }
}
