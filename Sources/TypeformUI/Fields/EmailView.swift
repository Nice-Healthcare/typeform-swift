#if canImport(SwiftUI)
import SwiftUI
import Typeform

struct EmailView: View {

    var value: Binding<ResponseValue?>
    var properties: Email
    var focused: FocusState<Bool>.Binding

    @State private var text: String = ""

    @Environment(\.presentationConfiguration) private var presentation

    private var prompt: Text? {
        guard let placeholder = properties.placeholder else {
            return nil
        }

        return Text(placeholder)
    }

    var body: some View {
        TextField("", text: $text, prompt: prompt)
            .fieldStyle()
            .focused(focused)
            .task {
                switch value.wrappedValue {
                case .string(let string):
                    text = string
                default:
                    text = ""
                }
            }
            .onChange(of: text) { newValue in
                if text.isEmpty {
                    value.wrappedValue = nil
                } else {
                    value.wrappedValue = .string(text)
                }
            }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    @FocusState var focused: Bool
    EmailView(
        value: $value,
        properties: Email(
            placeholder: "Enter valid email address",
        ),
        focused: $focused,
    )
}
#endif
