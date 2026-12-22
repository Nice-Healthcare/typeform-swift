#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct UploadLabelStyle: LabelStyle {

    @Environment(\.buttonConfiguration) private var button
    @Environment(\.typographyConfiguration) private var typography
    @Environment(\.uploadConfiguration) private var upload

    private var backgroundColor: Color {
        upload.theme.unselectedBackgroundColor
    }

    private var strokeColor: Color {
        upload.theme.unselectedStrokeColor
    }

    private var strokeWidth: Double {
        upload.theme.unselectedStrokeWidth
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: upload.actionRadius)
    }

    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.icon
            configuration.title
        }
        .font(typography.bodyFont)
        .foregroundColor(typography.bodyColor)
        .frame(maxWidth: .infinity)
        .padding(button.padding)
        .background(
            backgroundColor.clipShape(shape),
        )
        .overlay(
            shape.stroke(strokeColor, lineWidth: strokeWidth),
        )
    }
}

#Preview("Upload Label Style") {
    Button {} label: {
        Label("Add", systemImage: "plus")
            .labelStyle(UploadLabelStyle())
    }
}
#endif
