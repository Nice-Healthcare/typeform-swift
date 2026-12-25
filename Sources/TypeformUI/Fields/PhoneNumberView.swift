#if canImport(SwiftUI)
import SwiftUI
import Typeform

struct PhoneNumberView: View {

    var value: Binding<ResponseValue?>
    var properties: PhoneNumber
    var focused: FocusState<Bool>.Binding

    @State private var text: String = ""

    @Environment(\.presentationConfiguration) private var presentation

    var body: some View {
        TextField("", text: $text)
            .fieldStyle()
            .focused(focused)
            #if os(iOS) || os(tvOS)
            .keyboardType(.phonePad)
            #endif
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
    PhoneNumberView(
        value: $value,
        properties: PhoneNumber(),
        focused: $focused,
    )
}
#endif
