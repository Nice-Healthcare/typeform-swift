#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview

struct DateStampView: View {

    var value: Binding<ResponseValue?>
    var properties: DateStamp
    var required: Bool

    @State private var toggle: Bool = false
    @State private var date: Date = Date()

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
                    DatePicker("", selection: $date, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .disabled(toggle)
                }
            }
        }
        .task {
            switch value.wrappedValue {
            case .date(let value):
                date = value
            default:
                date = Date()
            }
        }
        .onChange(of: toggle) { _ in
            updateState()
        }
        .onChange(of: date) { _ in
            updateState()
        }
    }

    private func updateState() {
        if toggle {
            value.wrappedValue = nil
        } else {
            value.wrappedValue = .date(date)
        }
    }
}

@available(macOS 14.0, iOS 17.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    DateStampView(
        value: $value,
        properties: .preview,
        required: false,
    )
}
#endif
