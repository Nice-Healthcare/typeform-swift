#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview

struct OpinionScaleView: View {

    var value: Binding<ResponseValue?>
    var properties: OpinionScale

    @State private var scale: Int?

    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography

    private var start: Int { properties.startAtOne ? 1 : 0 }
    private var end: Int { properties.startAtOne ? properties.steps : properties.steps - 1 }
    private var range: ClosedRange<Double> { Double(start - 1) ... Double(end) }
    private var sliderValue: String {
        if let scale {
            "\(scale)"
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
                        if let scale {
                            Double(scale)
                        } else {
                            Double(start - 1)
                        }
                    }, set: { newValue in
                        let rounded = Int(newValue.rounded())
                        if rounded == (start - 1) {
                            scale = nil
                        } else {
                            scale = rounded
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
        .task {
            switch value.wrappedValue {
            case .int(let int):
                scale = int
            default:
                scale = nil
            }
        }
        .onChange(of: scale) { newValue in
            if let response = scale {
                value.wrappedValue = .int(response)
            } else {
                value.wrappedValue = nil
            }
        }
    }
}

@available(macOS 14.0, iOS 17.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    OpinionScaleView(
        value: $value,
        properties: .preview,
    )
}
#endif
