#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct YesNoView: View {

    var state: Binding<ResponseState>
    var properties: YesNo
    var validations: Validations?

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
        .onAppear {
            registerState()
        }
        .onChange(of: selected) { _ in
            updateState()
        }
    }

    private func registerState() {
        switch state.wrappedValue.response {
        case .bool(let bool):
            selected = bool
        default:
            selected = nil
        }

        updateState()
    }

    private func updateState() {
        var state = state.wrappedValue

        if let response = selected {
            state.response = .bool(response)
        } else {
            state.response = nil
        }

        if let validations, validations.required {
            state.invalid = selected == nil
        } else {
            state.invalid = false
        }

        self.state.wrappedValue = state
    }
}

struct YesNoView_Previews: PreviewProvider {
    static var previews: some View {
        YesNoView(
            state: .constant(ResponseState()),
            properties: .preview,
        )
    }
}
#endif
