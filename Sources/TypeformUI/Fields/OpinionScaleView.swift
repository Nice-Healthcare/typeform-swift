#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview

struct OpinionScaleView: View {

    var state: Binding<ResponseState>
    var properties: OpinionScale
    var validations: Validations?

    @State private var value: Int?

    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography

    private var start: Int { properties.startAtOne ? 1 : 0 }
    private var end: Int { properties.startAtOne ? properties.steps : properties.steps - 1 }
    private var range: ClosedRange<Double> { Double(start - 1) ... Double(end) }
    private var sliderValue: String {
        if let value {
            "\(value)"
        } else {
            localization.emptyChoice
        }
    }

    private var leadingLabel: String {
        if let labels = properties.labels {
            String(format: "%d: %@", start, labels.leading ?? "")
        } else {
            String(format: "%d", start)
        }
    }

    private var trailingLabel: String {
        if let labels = properties.labels {
            String(format: "%d: %@", end, labels.trailing ?? "")
        } else {
            String(format: "%d", end)
        }
    }

    var body: some View {
        VStack(alignment: .center, spacing: presentation.contentVerticalSpacing) {
            Text(sliderValue)
                .font(typography.bodyFont)
                .foregroundColor(typography.bodyColor)

            Slider(
                value: Binding(
                    get: {
                        if let value {
                            Double(value)
                        } else {
                            Double(start - 1)
                        }
                    }, set: { newValue in
                        let rounded = Int(newValue.rounded())
                        if rounded == (start - 1) {
                            value = nil
                        } else {
                            value = rounded
                        }
                    },
                ),
                in: range,
                step: 1.0,
            )

            HStack(alignment: .top) {
                Text(leadingLabel)
                    .font(typography.captionFont)
                    .foregroundColor(typography.captionColor)
                    .frame(width: 120, alignment: .leading)

                Spacer()
                // TODO: Handle Possible 'Center' Label

                Text(trailingLabel)
                    .font(typography.captionFont)
                    .foregroundColor(typography.captionColor)
                    .multilineTextAlignment(.trailing)
                    .frame(width: 120, alignment: .trailing)
            }
        }
        .onAppear {
            registerState()
        }
        .onChange(of: value) { _ in
            updateState()
        }
    }

    private func registerState() {
        switch state.wrappedValue.response {
        case .int(let int):
            value = int
        default:
            value = nil
        }

        updateState()
    }

    private func updateState() {
        var state = state.wrappedValue

        if let response = value {
            state.response = .int(response)
        } else {
            state.response = nil
        }

        if let validations, validations.required {
            state.invalid = value == nil
        } else {
            state.invalid = false
        }

        self.state.wrappedValue = state
    }
}

struct OpinionScaleView_Previews: PreviewProvider {
    static var previews: some View {
        OpinionScaleView(
            state: .constant(ResponseState()),
            properties: .preview,
        )
    }
}
#endif
