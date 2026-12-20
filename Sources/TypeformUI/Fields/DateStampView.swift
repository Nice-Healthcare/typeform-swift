#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview

struct DateStampView: View {

    var state: Binding<ResponseState>
    var properties: DateStamp
    var validations: Validations?
    var required: Bool

    @State private var toggle: Bool = false
    @State private var value: Date = Date()

    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography

    var body: some View {
        VStack(spacing: presentation.contentVerticalSpacing) {
            if !required {
                Toggle(isOn: $toggle) {
                    Text(localization.nullDate)
                        .font(typography.promptFont)
                        .foregroundColor(typography.promptColor)
                }
                .tint(.accentColor)
            }

            if required || !toggle {
                HStack {
                    DatePicker("", selection: $value, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .disabled(toggle)
                }
            }
        }
        .onAppear {
            registerState()
        }
        .onChange(of: toggle) { _ in
            updateState()
        }
        .onChange(of: value) { _ in
            updateState()
        }
    }

    private func registerState() {
        switch state.wrappedValue.response {
        case .date(let date):
            value = date
        default:
            value = Date()
        }

        updateState()
    }

    private func updateState() {
        var state = state.wrappedValue

        if toggle {
            state.response = nil
        } else {
            state.response = .date(value)
        }

        if let validations, validations.required {
            state.invalid = state.response == nil
        } else {
            state.invalid = false
        }

        self.state.wrappedValue = state
    }
}

struct DateStampView_Previews: PreviewProvider {
    static var previews: some View {
        DateStampView(
            state: .constant(ResponseState()),
            properties: .preview,
            required: false,
        )
    }
}
#endif
