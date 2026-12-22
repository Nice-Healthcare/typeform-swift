#if canImport(SwiftUI)
import SwiftUI

struct CheckboxComponentView: View {

    let selected: Bool

    @Environment(\.checkboxConfiguration) private var checkbox

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: checkbox.cornerRadius)
                .foregroundColor(selected ? checkbox.theme.selectedBackgroundColor : checkbox.theme.unselectedBackgroundColor)

            RoundedRectangle(cornerRadius: checkbox.cornerRadius)
                .stroke(selected ? checkbox.theme.selectedStrokeColor : checkbox.theme.unselectedStrokeColor, lineWidth: 1.0)

            if selected {
                Image(systemName: "checkmark")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(checkbox.theme.selectedForegroundColor)
                    .padding(4)
            }
        }
        .aspectRatio(1.0, contentMode: .fill)
    }
}

#Preview {
    VStack {
        CheckboxComponentView(
            selected: false,
        )
        .frame(width: 20, height: 20)

        CheckboxComponentView(
            selected: true,
        )
        .frame(width: 20, height: 20)
    }
    .frame(width: 40, height: 60)
}
#endif
