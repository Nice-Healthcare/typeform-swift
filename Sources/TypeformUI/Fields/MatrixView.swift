#if canImport(SwiftUI)
import SwiftUI
import Typeform
import TypeformPreview

struct MatrixView: View {

    var value: Binding<ResponseValue?>
    var properties: Matrix

    @State private var selections: [Reference: [Choice]] = [:]

    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography

    var body: some View {
        VStack(alignment: .leading, spacing: presentation.contentVerticalSpacing) {
            Grid {
                GridRow {
                    Text("")
                    ForEach(properties.columns, id: \.self) { column in
                        Text(column)
                            .font(typography.bodyFont)
                            .foregroundColor(typography.bodyColor)
                    }
                }

                ForEach(properties.questions) { iteration in
                    Divider()

                    GridRow {
                        Text(iteration.title)
                            .font(typography.bodyFont)
                            .foregroundColor(typography.bodyColor)
                            .frame(maxWidth: .infinity, alignment: .trailing)

                        ForEach(iteration.question.choices) { choice in
                            Button {
                                var choices = selections[iteration.ref] ?? []
                                if properties.allowMultipleSelections {
                                    if let index = choices.firstIndex(of: choice) {
                                        choices.remove(at: index)
                                    } else {
                                        choices.append(choice)
                                    }
                                } else {
                                    choices = [choice]
                                }
                                selections[iteration.ref] = choices
                            } label: {}
                                .buttonStyle(
                                    IntermittentChoiceButtonStyle(
                                        allowsMultipleSelection: properties.allowMultipleSelections,
                                        selected: selections[iteration.ref]?.contains(choice) ?? false,
                                    ),
                                )
                        }
                    }
                    .multilineTextAlignment(.trailing)
                }
            }
        }
        .onAppear {
            switch value.wrappedValue {
            case .choicesByReference(let dictionary):
                selections = dictionary
            default:
                selections = properties.questions.reduce(into: [Reference: [Choice]]()) { partialResult, iteration in
                    partialResult.updateValue([], forKey: iteration.ref)
                }
            }
        }
        .onChange(of: selections) { newValue in
            if newValue.values.contains(where: { !$0.isEmpty }) {
                value.wrappedValue = .choicesByReference(newValue)
            } else {
                value.wrappedValue = nil
            }
        }
    }
}

@available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    @Previewable @State var value: ResponseValue?
    ScrollView {
        MatrixView(
            value: $value,
            properties: {
                let form = try! Bundle.typeformPreview.decode(Typeform.Form.self, forResource: "MatrixExample")
                let field = form.field(withId: "3LifzqG22m1P")!
                guard case .matrix(let matrix) = field.properties else {
                    fatalError()
                }

                return matrix
            }(),
        )
        .padding()
    }
}
#endif
