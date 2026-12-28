#if canImport(SwiftUI)
import SwiftUI
import Typeform

struct InlineGroupView: View {

    var value: Binding<ResponseValue?>
    var properties: InlineGroup
    var focused: FocusState<Bool>.Binding

    @State private var groupResponses: Responses = Responses()

    @Environment(\.presentationConfiguration) private var presentation

    var body: some View {
        VStack(alignment: .leading, spacing: presentation.contentVerticalSpacing) {
            ForEach(properties.fields) { field in
                Text(field.title)

                switch field.properties {
                case .email(let email):
                    EmailView(
                        value: Binding {
                            groupResponses[field.ref]
                        } set: { newValue in
                            groupResponses[field.ref] = newValue
                        },
                        properties: email,
                        focused: focused,
                    )
                case .phoneNumber(let phoneNumber):
                    PhoneNumberView(
                        value: Binding {
                            groupResponses[field.ref]
                        } set: { newValue in
                            groupResponses[field.ref] = newValue
                        },
                        properties: phoneNumber,
                        focused: focused,
                    )
                case .shortText(let shortText):
                    ShortTextView(
                        value: Binding {
                            groupResponses[field.ref]
                        } set: { newValue in
                            groupResponses[field.ref] = newValue
                        },
                        properties: shortText,
                        focused: focused,
                    )
                default:
                    Text("Unsupported Field Type")
                }
            }
        }
        .task {
            switch value.wrappedValue {
            case .responseValueByReference(let responses):
                groupResponses = responses
            default:
                groupResponses = Responses()
            }
        }
        .onChange(of: groupResponses) { newValue in
            value.wrappedValue = .responseValueByReference(newValue)
        }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    @FocusState var focused: Bool
    InlineGroupView(
        value: $value,
        properties: InlineGroup(
            fields: [
                Field(
                    id: "abc123",
                    type: .shortText,
                    title: "First name",
                    properties: .shortText(ShortText(placeholder: "Jane")),
                ),
                Field(
                    id: "abc456",
                    type: .shortText,
                    title: "Last name",
                    properties: .shortText(ShortText(placeholder: "Smith")),
                ),
                Field(
                    id: "abc789",
                    type: .phoneNumber,
                    title: "Phone number",
                    properties: .phoneNumber(PhoneNumber()),
                ),
            ],
        ),
        focused: $focused,
    )
}
#endif
