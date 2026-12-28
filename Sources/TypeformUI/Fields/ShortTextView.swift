#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct ShortTextView: View {

    var value: Binding<ResponseValue?>
    var properties: ShortText
    var focused: FocusState<Bool>.Binding

    @State private var text: String = ""

    private var placeholder: Text? {
        guard let placeholder = properties.placeholder else {
            return nil
        }

        return Text(placeholder)
    }

    var body: some View {
        TextField("", text: $text, prompt: placeholder)
            .fieldStyle()
            .focused(focused)
            .task {
                switch value.wrappedValue {
                case .string(let value):
                    text = value
                default:
                    text = ""
                }
            }
            .onChange(of: text) { newValue in
                if newValue.isEmpty {
                    value.wrappedValue = nil
                } else {
                    value.wrappedValue = .string(newValue)
                }
            }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    @FocusState var focused: Bool
    ShortTextView(
        value: $value,
        properties: .preview,
        focused: $focused,
    )
}
#endif
