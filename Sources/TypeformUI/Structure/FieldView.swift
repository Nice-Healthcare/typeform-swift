#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview

struct FieldView<Header: View, Footer: View>: View {

    let form: Typeform.Form
    let field: Field
    let group: Typeform.Group?
    let conclusion: (Conclusion) -> Void
    let header: () -> Header
    let footer: () -> Footer

    @State private var responseValue: ResponseValue?
    @State private var responses: Responses
    @State private var next: Position?
    @State private var cancel: Bool = false
    @State private var invalid: Bool = false
    @FocusState private var focused: Bool

    @Environment(\.callToActionConfiguration) private var callToAction
    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography

    private var nextTitle: String {
        switch field.properties {
        case .group(let group):
            group.button_text
        case .statement(let statement):
            statement.button_text
        default:
            localization.next
        }
    }

    init(
        form: Typeform.Form,
        field: Field,
        group: Typeform.Group?,
        responses: Responses,
        conclusion: @escaping (Conclusion) -> Void,
        @ViewBuilder header: @escaping () -> Header,
        @ViewBuilder footer: @escaping () -> Footer,
    ) {
        self.form = form
        self.field = field
        self.group = group
        self.conclusion = conclusion
        self.header = header
        self.footer = footer
        _responseValue = State(initialValue: responses[field.ref])
        _responses = State(initialValue: responses)
    }

    var body: some View {
        VStack(spacing: 0) {
            header()

            ScrollView {
                VStack(alignment: .leading, spacing: presentation.titleDescriptionVerticalSpacing) {
                    Text(field.title)
                        .font(typography.titleFont)
                        .foregroundColor(typography.titleColor)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(alignment: .leading, spacing: presentation.descriptionContentVerticalSpacing) {
                        if let description = field.properties.description {
                            Text(description)
                                .font(typography.captionFont)
                                .foregroundColor(typography.captionColor)
                        }

                        if let attachment = field.attachment {
                            AttachmentView(attachment: attachment)
                        }

                        switch field.properties {
                        case .checkbox(let properties):
                            CheckboxView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .date(let properties):
                            DateStampView(
                                value: $responseValue,
                                properties: properties,
                                required: field.validations?.required ?? false,
                            )
                        case .dropdown(let properties):
                            DropdownView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .email(let properties):
                            EmailView(
                                value: $responseValue,
                                properties: properties,
                                focused: $focused,
                            )
                        case .fileUpload(let properties):
                            FileUploadView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .group:
                            EmptyView()
                        case .inlineGroup(let properties):
                            InlineGroupView(
                                value: $responseValue,
                                properties: properties,
                                focused: $focused,
                            )
                        case .legal(let properties):
                            LegalView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .longText(let properties):
                            LongTextView(
                                value: $responseValue,
                                properties: properties,
                                focused: $focused,
                            )
                        case .matrix(let properties):
                            MatrixView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .multipleChoice(let properties):
                            MultipleChoiceView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .netPromoterScore(let properties):
                            NetPromoterScoreView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .number(let properties):
                            NumberView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .opinionScale(let properties):
                            OpinionScaleView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .phoneNumber(let properties):
                            PhoneNumberView(
                                value: $responseValue,
                                properties: properties,
                                focused: $focused,
                            )
                        case .pictureChoice(let properties):
                            PictureChoiceView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .ranking(let properties):
                            RankingView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .rating(let properties):
                            RatingView(
                                value: $responseValue,
                                properties: properties,
                            )
                        case .shortText(let properties):
                            ShortTextView(
                                value: $responseValue,
                                properties: properties,
                                focused: $focused,
                            )
                        case .statement:
                            EmptyView()
                        case .website(let properties):
                            WebsiteView(
                                value: $responseValue,
                                properties: properties,
                                focused: $focused,
                            )
                        case .yesNo(let properties):
                            YesNoView(
                                value: $responseValue,
                                properties: properties,
                            )
                        }
                    }

                    if presentation.layout == .inline {
                        navigation(next: next)
                    }
                }
                .padding(presentation.contentInsets)
            }

            VStack(spacing: callToAction.verticalSpacing) {
                if presentation.layout == .callToAction {
                    Divider()
                        .foregroundColor(callToAction.dividerColor)

                    navigation(next: next)
                        .padding(callToAction.insets)
                }

                footer()
            }
            .background(
                callToAction.backgroundColor
                    .edgesIgnoringSafeArea(.bottom),
            )
        }
        .background(presentation.backgroundColor)
        #if !os(tvOS) && !os(visionOS)
        .scrollDismissesKeyboard(.interactively)
        #endif
        .task {
            validate()
        }
        .onChange(of: responseValue) { newValue in
            validate()
        }
        .toolbar {
            ToolbarItemGroup(placement: .primaryAction) {
                Button {
                    focused = false
                    if presentation.skipWelcomeScreen, responses.isEmpty {
                        conclusion(.canceled)
                    } else {
                        cancel = true
                    }
                } label: {
                    Label(localization.exit, systemImage: "xmark")
                }
                .buttonStyle(.borderless)

                if presentation.layout == .navigation {
                    navigation(next: next)
                        .buttonStyle(.borderless)
                }
            }
        }
        .alert(localization.abandonConfirmationTitle, isPresented: $cancel) {
            Button(localization.cancel, role: .cancel) {
                cancel = false
            }

            Button(localization.abandonConfirmationAction, role: .destructive) {
                cancel = false
                conclusion(.abandoned(responses))
            }
        } message: {
            Text(localization.abandonConfirmationMessage)
        }
    }

    private func validate() {
        responses[field.ref] = responseValue
        let required = field.validations?.required ?? false

        if let responseValue {
            var fieldResponse = Responses()
            fieldResponse[field.ref] = responseValue

            do {
                try form.validate(responses: fieldResponse)
                invalid = false
            } catch {
                invalid = true
            }
        } else {
            invalid = required ? true : false
        }

        determineNext()
    }

    private func determineNext() {
        next = try? form.next(from: .field(field, group), given: responses)
    }

    private func navigation(next: Position?) -> some View {
        NavigationLink {
            switch next {
            case .field(let field, let group):
                FieldView(
                    form: form,
                    field: field,
                    group: group,
                    responses: responses,
                    conclusion: conclusion,
                    header: header,
                    footer: footer,
                )
            case .screen(let screen):
                ScreenView(
                    form: form,
                    screen: screen,
                    responses: responses,
                    conclusion: conclusion,
                    header: header,
                    footer: footer,
                )
            case .none:
                RejectedView(
                    form: form,
                    responses: responses,
                    conclusion: conclusion,
                )
            }
        } label: {
            Text(nextTitle)
        }
        .disabled(next == nil || invalid)
    }
}

extension FieldView where Footer == EmptyView {
    init(
        form: Typeform.Form,
        field: Field,
        group: Typeform.Group?,
        responses: Responses,
        conclusion: @escaping (Conclusion) -> Void,
        @ViewBuilder header: @escaping () -> Header,
    ) {
        self.form = form
        self.field = field
        self.group = group
        self.conclusion = conclusion
        self.header = header
        footer = { Footer() }
        _responseValue = State(initialValue: responses[field.ref])
        _responses = State(initialValue: responses)
    }
}

extension FieldView where Header == EmptyView {
    init(
        form: Typeform.Form,
        field: Field,
        group: Typeform.Group?,
        responses: Responses,
        conclusion: @escaping (Conclusion) -> Void,
        @ViewBuilder footer: @escaping () -> Footer,
    ) {
        self.form = form
        self.field = field
        self.group = group
        self.conclusion = conclusion
        header = { Header() }
        self.footer = footer
        _responseValue = State(initialValue: responses[field.ref])
        _responses = State(initialValue: responses)
    }
}

extension FieldView where Footer == EmptyView, Header == EmptyView {
    init(
        form: Typeform.Form,
        field: Field,
        group: Typeform.Group?,
        settings: Settings,
        responses: Responses,
        conclusion: @escaping (Conclusion) -> Void,
    ) {
        self.form = form
        self.field = field
        self.group = group
        self.conclusion = conclusion
        header = { Header() }
        footer = { Footer() }
        _responseValue = State(initialValue: responses[field.ref])
        _responses = State(initialValue: responses)
    }
}

#Preview("Field View") {
    NavigationStack {
        VStack {
            FieldView(
                form: .medicalIntake23,
                field: .field(withRef: .multipleChoice_One),
                group: nil,
                settings: Settings(),
                responses: [
                    .multipleChoice_One: .choice(
                        Choice(
                            id: "Sx6ZqqmkAHOI",
                            ref: Reference(uuidString: "4f6732f3-d3b6-4c83-9c3e-a4945a004507")!,
                            label: "An update or follow-up on how you are feeling regarding an illness or injury that was discussed with a Specialty medical provider",
                        ),
                    ),
                ],
                conclusion: { _ in },
            )
        }
    }
}
#endif
