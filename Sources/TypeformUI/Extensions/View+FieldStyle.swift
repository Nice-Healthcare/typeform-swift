#if canImport(SwiftUI)
import SwiftUI

struct FieldStyleViewModifier: ViewModifier {

    @Environment(\.fieldConfiguration) private var field

    private var shape: RoundedRectangle { RoundedRectangle(cornerRadius: field.cornerRadius) }

    func body(content: Content) -> some View {
        content
            .padding(.horizontal, field.horizontalInset)
            .padding(.vertical, field.verticalInset)
            .background(
                field.backgroundColor.clipShape(shape),
            )
            .overlay(
                shape.stroke(field.strokeColor, lineWidth: field.strokeWidth),
            )
    }
}

extension View {
    func fieldStyle() -> some View {
        modifier(FieldStyleViewModifier())
    }
}

#Preview {
    VStack {
        Text("Elements")
    }
}
#endif
