#if canImport(SwiftUI)
import SwiftUI

struct RadioComponentView: View {

    let selected: Bool

    @Environment(\.radioConfiguration) private var radio

    var body: some View {
        ZStack {
            Circle()
                .foregroundColor(selected ? radio.theme.selectedBackgroundColor : radio.theme.unselectedBackgroundColor)

            Circle()
                .stroke(selected ? radio.theme.selectedStrokeColor : radio.theme.unselectedStrokeColor, lineWidth: 1.0)

            if selected {
                Circle()
                    .foregroundColor(radio.theme.selectedForegroundColor)
                    .padding(4)
            }
        }
        .aspectRatio(1.0, contentMode: .fill)
    }
}

#Preview {
    VStack {
        RadioComponentView(
            selected: false,
        )
        .frame(width: 20, height: 20)

        RadioComponentView(
            selected: true,
        )
        .frame(width: 20, height: 20)
    }
    .frame(width: 40, height: 60)
}
#endif
