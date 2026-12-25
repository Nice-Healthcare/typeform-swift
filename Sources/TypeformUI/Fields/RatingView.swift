#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct RatingView: View {

    var value: Binding<ResponseValue?>
    var properties: Rating

    @State private var rating: Int?

    @Environment(\.typographyConfiguration) private var typography
    @Environment(\.ratingConfiguration) private var ratingConfiguration

    private var grid: [GridItem] {
        (0 ..< properties.steps).map { _ in GridItem(.flexible()) }
    }

    private var range: Range<Int> {
        .init(1 ... properties.steps)
    }

    private var outlinedImage: String {
        switch properties.shape.lowercased() {
        case "cloud": "cloud"
        default: "star"
        }
    }

    private var filledImage: String {
        switch properties.shape.lowercased() {
        case "cloud": "cloud.fill"
        default: "star.fill"
        }
    }

    var body: some View {
        LazyVGrid(columns: grid) {
            ForEach(range, id: \.self) { step in
                Button {
                    if rating == step {
                        rating = nil
                    } else {
                        rating = step
                    }
                } label: {
                    VStack(alignment: .center) {
                        Image(systemName: (rating ?? 0) >= step ? filledImage : outlinedImage)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .foregroundColor(color(forStep: step))
                            .padding([.leading, .trailing], 6)

                        Text("\(step)")
                            .font(typography.promptFont)
                            .foregroundColor(typography.promptColor)
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .task {
            switch value.wrappedValue {
            case .int(let int):
                rating = int
            default:
                rating = nil
            }
        }
        .onChange(of: rating) { newValue in
            if let newValue {
                value.wrappedValue = .int(newValue)
            } else {
                value.wrappedValue = nil
            }
        }
    }

    private func color(forStep step: Int) -> Color {
        (rating ?? 0) >= step ? ratingConfiguration.theme.selectedForegroundColor : ratingConfiguration.theme.unselectedForegroundColor
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    RatingView(
        value: $value,
        properties: .preview,
    )
    .padding()
}
#endif
