#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct NumberView: View {

    var value: Binding<ResponseValue?>
    var properties: Number

    @State private var number: Int?

    var body: some View {
        TextField("", value: $number, format: .number)
            #if os(iOS) || os(tvOS)
            .keyboardType(.numberPad)
            #endif
            .fieldStyle()
            .task {
                switch value.wrappedValue {
                case .int(let value):
                    number = value
                default:
                    number = nil
                }
            }
            .onChange(of: number) { newValue in
                if let newValue {
                    value.wrappedValue = .int(newValue)
                } else {
                    value.wrappedValue = nil
                }
            }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    NumberView(
        value: $value,
        properties: .preview,
    )
}
#endif
