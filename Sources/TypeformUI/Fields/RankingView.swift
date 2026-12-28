#if canImport(SwiftUI)
import SwiftUI
import Typeform

struct RankingView: View {

    var value: Binding<ResponseValue?>
    var properties: Ranking

    @State private var rank: [Choice] = []
    @State private var initial: Bool = true
    @State private var ranked: Bool = false

    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography

    private var range: ClosedRange<Int> { Int(1) ... Int(rank.count) }

    var body: some View {
        VStack(alignment: .leading, spacing: presentation.contentVerticalSpacing) {
            ForEach(rank) { choice in
                HStack {
                    #if os(tvOS) || os(watchOS)
                    #warning("TODO: tvOS & watchOS non-menu solutions")
                    #else
                    Menu {
                        ForEach(range, id: \.self) { index in
                            Button {
                                rankChoice(choice, index: index)
                            } label: {
                                Text(index.formatted())
                            }
                        }
                    } label: {
                        Label {
                            Text(ranked ? ((rank.firstIndex(of: choice) ?? 0) + 1).formatted() : "-")
                        } icon: {
                            Image(systemName: "chevron.down")
                        }
                    }
                    #endif

                    Text(choice.label)
                }
            }
        }
        .task {
            switch value.wrappedValue {
            case .choices(let choices):
                rank = choices
                ranked = true
            default:
                var choices = properties.choices
                if properties.randomize {
                    choices.shuffle()
                }

                rank = choices
                ranked = false
            }
        }
        .onChange(of: rank) { newValue in
            if initial {
                initial = false
            } else {
                value.wrappedValue = .choices(newValue)
                ranked = true
            }
        }
    }

    private func rankChoice(_ choice: Choice, index: Int) {
        var choices = rank
        if let idx = choices.firstIndex(of: choice) {
            let element = choices.remove(at: idx)
            choices.insert(element, at: index - 1)
        }
        rank = choices
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    ScrollView {
        RankingView(
            value: $value,
            properties: Ranking(
                choices: [
                    Choice(
                        id: "1",
                        ref: "2339AE37-0014-49DC-B15F-F2A5BA361ADA",
                        label: "Alpha",
                    ),
                    Choice(
                        id: "2",
                        ref: "C2C5C829-644B-4E3D-B692-FCCB5428103F",
                        label: "Beta",
                    ),
                    Choice(
                        id: "3",
                        ref: "6686329C-B5EF-4533-BF21-FDAF3BE320B3",
                        label: "Gamma",
                    ),
                    Choice(
                        id: "4",
                        ref: "EAA9192E-2861-4BA2-8313-2ED4CA406301",
                        label: "Delta",
                    ),
                ],
                description: "",
                randomize: true,
                allowMultipleSelection: false,
            ),
        )
        .padding()
    }
}
#endif
