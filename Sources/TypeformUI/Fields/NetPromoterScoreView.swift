#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct NetPromoterScoreView: View {

    var value: Binding<ResponseValue?>
    var properties: NetPromoterScore

    @State private var score: Int?

    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography
    @Environment(\.ratingConfiguration) private var ratingConfiguration

    /// Typeform changes the display based on available width.
    /// All in a row if wide enough
    /// Split across two rows - with stacked leading labels in narrow presentations.
    private var grid: [GridItem] {
        (0 ..< properties.steps).map { _ in GridItem(.flexible()) }
    }

    private var range: Range<Int> {
        Range(0 ... (properties.steps - 1))
    }

    var body: some View {
        VStack(alignment: .center, spacing: presentation.contentVerticalSpacing) {
            LazyVGrid(columns: grid) {
                ForEach(range, id: \.self) { step in
                    Button {
                        if score == step {
                            score = nil
                        } else {
                            score = step
                        }
                    } label: {
                        Text("\(step)")
                            .font(typography.promptFont)
                            .foregroundColor(score == step ? typography.bodyColor : typography.promptColor)
                    }
                    .buttonStyle(.plain)
                }
            }

            HStack(alignment: .top) {
                Text(localization.unlikely)
                    .font(typography.captionFont)
                    .foregroundColor(typography.captionColor)
                    .frame(width: 120, alignment: .leading)

                Spacer()

                Text(localization.likely)
                    .font(typography.captionFont)
                    .foregroundColor(typography.captionColor)
                    .multilineTextAlignment(.trailing)
                    .frame(width: 120, alignment: .trailing)
            }
        }
        .task {
            switch value.wrappedValue {
            case .int(let int):
                score = int
            default:
                score = nil
            }
        }
        .onChange(of: score) { newValue in
            if let newValue {
                value.wrappedValue = .int(newValue)
            } else {
                value.wrappedValue = nil
            }
        }
    }

    private func color(forStep step: Int) -> Color {
        (score ?? 0) >= step ? ratingConfiguration.theme.selectedForegroundColor : ratingConfiguration.theme.unselectedForegroundColor
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    NetPromoterScoreView(
        value: $value,
        properties: NetPromoterScore(),
    )
    .padding()
}
#endif
