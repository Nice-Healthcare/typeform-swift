#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct DropdownView: View {

    var value: Binding<ResponseValue?>
    var properties: Dropdown

    @State private var selected: Choice?

    @Environment(\.localizationConfiguration) private var localization

    private var choices: [Choice] {
        var choices = properties.choices
        if properties.alphabetical {
            choices.sort(by: { $0.label < $1.label })
        }
        if properties.randomize {
            choices.shuffle()
        }
        return choices
    }

    var body: some View {
        Picker(selection: $selected) {
            Text(localization.emptyChoice)
                .tag(Choice?.none)

            ForEach(choices) { choice in
                Text(choice.label)
                    .tag(Choice?.some(choice))
            }
        } label: {
            Text(selected?.label ?? localization.emptyChoice)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        .fieldStyle()
        .task {
            switch value.wrappedValue {
            case .choice(let choice):
                selected = choice
            default:
                selected = nil
            }
        }
        .onChange(of: selected) { newValue in
            if let newValue {
                value.wrappedValue = .choice(newValue)
            } else {
                value.wrappedValue = nil
            }
        }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    DropdownView(
        value: $value,
        properties: .preview,
    )
}
#endif
