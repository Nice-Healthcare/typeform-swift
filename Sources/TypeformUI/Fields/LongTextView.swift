#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview

struct LongTextView: View {

    var state: Binding<ResponseState>
    var properties: LongText
    var validations: Validations?
    var focused: FocusState<Bool>.Binding

    @State private var value: String = ""

    @Environment(\.fieldConfiguration) private var field

    private var shape: RoundedRectangle { RoundedRectangle(cornerRadius: field.cornerRadius) }

    var body: some View {
        ZStack {
            field.backgroundColor.clipShape(shape)

            if #available(iOS 16.0, macOS 13.0, *) {
                TextEditor(text: $value)
                    .scrollContentBackground(.hidden)
                    .padding(.horizontal, field.horizontalInset)
                    .padding(.vertical, field.verticalInset)
            } else {
                TextEditor(text: $value)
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
        .onAppear {
            registerState()
        }
        .onChange(of: value) { _ in
            updateState()
        }
    }

    private func registerState() {
        switch state.wrappedValue.response {
        case .string(let string):
            value = string
        default:
            value = ""
        }

        updateState()
    }

    private func updateState() {
        var state = state.wrappedValue

        if value.isEmpty {
            state.response = nil
        } else {
            state.response = .string(value)
        }

        if let validations, validations.required {
            state.invalid = value.isEmpty
        } else {
            state.invalid = false
        }

        self.state.wrappedValue = state
    }
}

struct LongTextView_Previews: PreviewProvider {
    @FocusState static var focused: Bool
    static var previews: some View {
        LongTextView(
            state: .constant(ResponseState()),
            properties: .preview,
            focused: $focused,
        )
    }
}
#endif
