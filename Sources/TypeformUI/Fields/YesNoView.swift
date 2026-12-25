#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct YesNoView: View {

    var value: Binding<ResponseValue?>
    var properties: YesNo

    @State private var selected: Bool?

    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation

    var body: some View {
        VStack(spacing: presentation.contentVerticalSpacing) {
            Button {
                selected = (selected == true) ? nil : true
            } label: {
                Text(localization.yes)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(IntermittentChoiceButtonStyle(
                allowsMultipleSelection: false,
                selected: selected == true,
            ))

            Button {
                selected = (selected == false) ? nil : false
            } label: {
                Text(localization.no)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(IntermittentChoiceButtonStyle(
                allowsMultipleSelection: false,
                selected: selected == false,
            ))
        }
        .task {
            switch value.wrappedValue {
            case .bool(let bool):
                selected = bool
            default:
                selected = nil
            }
        }
        .onChange(of: selected) { newValue in
            if let newValue {
                value.wrappedValue = .bool(newValue)
            } else {
                value.wrappedValue = nil
            }
        }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    YesNoView(
        value: $value,
        properties: .preview,
    )
}
#endif
