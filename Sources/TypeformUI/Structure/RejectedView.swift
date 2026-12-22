#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct RejectedView: View {

    let form: Typeform.Form
    let responses: Responses
    let conclusion: (Conclusion) -> Void

    @Environment(\.callToActionConfiguration) private var callToAction
    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack {
                    Image(systemName: "exclamationmark.triangle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 50.0)
                        .foregroundColor(.accentColor)
                        .padding(.bottom, 40)

                    if presentation.layout == .inline {
                        Button {
                            conclusion(.rejected(responses))
                        } label: {
                            Text(localization.finish)
                        }
                    }
                }
                .padding(presentation.contentInsets)
            }

            if presentation.layout == .callToAction {
                VStack(spacing: callToAction.verticalSpacing) {
                    Divider()
                        .foregroundColor(callToAction.dividerColor)

                    Button {
                        conclusion(.rejected(responses))
                    } label: {
                        Text(localization.finish)
                    }
                    .padding(callToAction.insets)
                }
                .background(callToAction.backgroundColor)
            }
        }
        .background(presentation.backgroundColor)
        .toolbar {
            ToolbarItemGroup(placement: .confirmationAction) {
                if presentation.layout == .navigation {
                    Button {
                        conclusion(.rejected(responses))
                    } label: {
                        Label(localization.finish, systemImage: "checkmark")
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        RejectedView(
            form: .medicalIntake23,
            responses: [:],
            conclusion: { _ in },
        )
    }
}
#endif
