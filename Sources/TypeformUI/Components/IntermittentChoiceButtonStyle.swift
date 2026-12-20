#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct IntermittentChoiceButtonStyle: ButtonStyle {

    enum IndicatorStyle {
        case radio
        case checkbox
    }

    let style: IndicatorStyle
    let selected: Bool

    @Environment(\.buttonConfiguration) private var button
    @Environment(\.typographyConfiguration) private var typography

    init(style: IndicatorStyle = .radio, selected: Bool) {
        self.style = style
        self.selected = selected
    }

    init(allowsMultipleSelection: Bool, selected: Bool) {
        style = allowsMultipleSelection ? .checkbox : .radio
        self.selected = selected
    }

    private var backgroundColor: Color {
        selected ? button.theme.selectedBackgroundColor : button.theme.unselectedBackgroundColor
    }

    private var strokeColor: Color {
        selected ? button.theme.selectedStrokeColor : button.theme.unselectedStrokeColor
    }

    private var strokeWidth: Double {
        selected ? button.theme.selectedStrokeWidth : button.theme.unselectedStrokeWidth
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: button.cornerRadius)
    }

    func makeBody(configuration: Configuration) -> some View {
        HStack {
            Group {
                switch style {
                case .radio:
                    RadioComponentView(
                        selected: selected,
                    )
                case .checkbox:
                    CheckboxComponentView(
                        selected: selected,
                    )
                }
            }
            .frame(width: 20, height: 20)

            configuration.label
                .font(typography.bodyFont)
                .foregroundColor(typography.bodyColor)
        }
        .padding(button.padding)
        .background(
            backgroundColor.clipShape(shape),
        )
        .overlay(
            shape.stroke(strokeColor, lineWidth: strokeWidth),
        )
    }
}

struct IntermittentChoiceButtonStyle_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            MultipleChoiceView(
                state: .constant(ResponseState()),
                properties: .preview_One,
            )
            .padding()
        }
        .previewDisplayName("Single Selection")

        ScrollView {
            MultipleChoiceView(
                state: .constant(ResponseState()),
                properties: .preview_Many,
            )
            .padding()
        }
        .previewDisplayName("Multiple Selection")
    }
}
#endif
