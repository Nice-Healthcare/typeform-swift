#if canImport(SwiftUI)
import SwiftUI
import Typeform

#warning("TODO: Handle 'None' & 'Other' Options")
struct PictureChoiceView: View {

    var value: Binding<ResponseValue?>
    var properties: PictureChoice

    @State private var selections: [Choice] = []

    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography

    private var choices: [Choice] {
        var choices = properties.choices
        if properties.randomize {
            choices.shuffle()
        }
        return choices
    }

    var body: some View {
        VStack(alignment: .leading, spacing: presentation.contentVerticalSpacing) {
            ForEach(choices) { choice in
                Button {
                    if properties.allowMultipleSelection {
                        if let index = selections.firstIndex(of: choice) {
                            selections.remove(at: index)
                        } else {
                            selections.append(choice)
                        }
                    } else {
                        selections = [choice]
                    }
                } label: {
                    VStack {
                        if let attachment = choice.attachment {
                            AttachmentView(attachment: attachment)
                        }

                        Text(choice.label)
                            .font(typography.bodyFont)
                            .foregroundColor(typography.bodyColor)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .buttonStyle(
                    IntermittentChoiceButtonStyle(
                        allowsMultipleSelection: properties.allowMultipleSelection,
                        selected: selections.contains(choice),
                    ),
                )
            }
        }
        .task {
            switch value.wrappedValue {
            case .choice(let choice):
                selections = [choice]
            case .choices(let choices):
                selections = choices
            default:
                selections = []
            }
        }
        .onChange(of: selections) { newValue in
            if properties.allowMultipleSelection {
                if !newValue.isEmpty {
                    value.wrappedValue = .choices(newValue)
                } else {
                    value.wrappedValue = nil
                }
            } else {
                if let choice = newValue.first {
                    value.wrappedValue = .choice(choice)
                } else {
                    value.wrappedValue = nil
                }
            }
        }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    PictureChoiceView(
        value: $value,
        properties: PictureChoice(
            choices: [
                Choice(
                    id: "1",
                    attachment: Attachment(
                        href: URL(string: "https://images.squarespace-cdn.com/content/v1/6359467401bf03391105cc58/71d6246c-7f9b-41a8-b65a-e3c56cb43aa1/primary-care.png")!,
                        type: .image,
                    ),
                ),
                Choice(
                    id: "2",
                    attachment: Attachment(
                        href: URL(string: "https://images.squarespace-cdn.com/content/v1/6359467401bf03391105cc58/963cdd62-04ff-4b4d-a2cd-d7b02c7c3fd1/mental-health.png")!,
                        type: .image,
                    ),
                ),
            ],
        ),
    )
}
#endif
