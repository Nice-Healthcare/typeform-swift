#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview

struct LongTextView: View {

    var value: Binding<ResponseValue?>
    var properties: LongText
    var focused: FocusState<Bool>.Binding

    @State private var text: String = ""

    @Environment(\.fieldConfiguration) private var field

    private var shape: RoundedRectangle { RoundedRectangle(cornerRadius: field.cornerRadius) }

    var body: some View {
        ZStack {
            field.backgroundColor.clipShape(shape)

            if #available(iOS 16.0, macOS 13.0, *) {
                TextEditor(text: $text)
                    .scrollContentBackground(.hidden)
                    .padding(.horizontal, field.horizontalInset)
                    .padding(.vertical, field.verticalInset)
            } else {
                TextEditor(text: $text)
                    .padding(.horizontal, field.horizontalInset)
                    .padding(.vertical, field.verticalInset)
                    #if canImport(UIKit)
                    .onAppear {
                        UITextView.appearance().backgroundColor = .clear
                    }
                    .onDisappear {
                        UITextView.appearance().backgroundColor = nil
                    }
                    #endif
            }
        }
        .focused(focused)
        .frame(idealHeight: 200, maxHeight: 200)
        .overlay(
            shape.stroke(field.strokeColor, lineWidth: field.strokeWidth),
        )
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

@available(macOS 14.0, iOS 17.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    @FocusState var focused: Bool
    LongTextView(
        value: $value,
        properties: .preview,
        focused: $focused,
    )
}
#endif
