#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

#warning("TODO: Handle 'None' & 'Other' Options")
struct MultipleChoiceView: View {

    var value: Binding<ResponseValue?>
    var properties: MultipleChoice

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
                    Text(choice.label)
                        .font(typography.bodyFont)
                        .foregroundColor(typography.bodyColor)
                        .frame(maxWidth: .infinity, alignment: .leading)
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
    ScrollView {
        VStack(spacing: 20) {
            MultipleChoiceView(
                value: $value,
                properties: .preview_One,
            )

            MultipleChoiceView(
                value: $value,
                properties: .preview_Many,
            )
        }
        .padding()
    }
}
#endif
