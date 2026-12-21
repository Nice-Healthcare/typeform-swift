#if canImport(SwiftUI)
import SwiftUI
import Typeform

struct CheckboxView: View {

    var value: Binding<ResponseValue?>
    var properties: Typeform.Checkbox

    @State private var checked: Bool = false

    @Environment(\.presentationConfiguration) private var presentation

    var body: some View {
        VStack(spacing: presentation.contentVerticalSpacing) {
            if let choice = properties.choices.first {
                Toggle(isOn: $checked) {
                    Text(choice.label)
                }
            }
        }
        .task {
            switch value.wrappedValue {
            case .bool(let value):
                checked = value
            default:
                checked = false
            }
        }
        .onChange(of: checked) { newValue in
            value.wrappedValue = .bool(checked)
        }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    CheckboxView(
        value: $value,
        properties: Typeform.Checkbox(
            description: nil,
            choices: [
                Choice(
                    id: "",
                    ref: "C8BAF3B9-6BAF-4C69-BE0A-F29BD6D7A6A5",
                    label: "Confirm your submission",
                ),
            ],
        ),
    )
}
#endif
