#if canImport(SwiftUI) && !os(watchOS) && !os(tvOS)
import SwiftUI
import Typeform
import TypeformPreview

struct ScreenView<Header: View, Footer: View>: View {

    let form: Typeform.Form
    let screen: any Screen
    let responses: Responses
    let conclusion: (Conclusion) -> Void
    let header: () -> Header
    let footer: () -> Footer

    @State private var next: Position?

    @Environment(\.callToActionConfiguration) private var callToAction
    @Environment(\.localizationConfiguration) private var localization
    @Environment(\.presentationConfiguration) private var presentation
    @Environment(\.typographyConfiguration) private var typography

    private var isWelcome: Bool {
        switch screen {
        case is WelcomeScreen:
            true
        default:
            false
        }
    }

    init(
        form: Typeform.Form,
        screen: any Screen,
        responses: Responses,
        conclusion: @escaping (Conclusion) -> Void,
        @ViewBuilder header: @escaping () -> Header,
        @ViewBuilder footer: @escaping () -> Footer,
    ) {
        self.form = form
        self.screen = screen
        self.responses = responses
        self.conclusion = conclusion
        self.header = header
        self.footer = footer
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: presentation.titleDescriptionVerticalSpacing) {
                    if let attachment = screen.attachment {
                        AttachmentView(attachment: attachment)
                    }

                    Text(screen.title)
                        .font(typography.titleFont)
                        .foregroundColor(typography.titleColor)

                    if presentation.layout == .inline {
                        if let next {
                            navigation(next: next)
                        }

                        if !isWelcome {
                            Button {
                                conclusion(.completed(responses, screen as! EndingScreen))
                            } label: {
                                Text(localization.finish)
                            }
                        }
                    }
                }
                .padding(presentation.contentInsets)
            }

            if presentation.layout == .callToAction {
                VStack(spacing: callToAction.verticalSpacing) {
                    Divider()
                        .foregroundColor(callToAction.dividerColor)

                    if let next {
                        navigation(next: next)
                            .padding(callToAction.insets)
                    }

                    if !isWelcome {
                        Button {
                            conclusion(.completed(responses, screen as! EndingScreen))
                        } label: {
                            Text(localization.finish)
                        }
                        .padding(callToAction.insets)
                    }
                }
                .background(callToAction.backgroundColor)
            }
        }
        .background(presentation.backgroundColor)
        #if os(iOS)
        .navigationBarBackButtonHidden()
        #endif
        .onAppear {
            next = try? form.next(from: .screen(screen), given: responses)
            if !isWelcome, presentation.skipEndingScreen {
                conclusion(.completed(responses, screen as! EndingScreen))
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .primaryAction) {
                if isWelcome {
                    Button {
                        conclusion(.canceled)
                    } label: {
                        Label(localization.exit, systemImage: "xmark")
                    }
                    .buttonStyle(.borderless)
                }

                if presentation.layout == .navigation {
                    if let next {
                        navigation(next: next)
                            .buttonStyle(.borderless)
                    }

                    if !isWelcome {
                        Button {
                            conclusion(.completed(responses, screen as! EndingScreen))
                        } label: {
                            Label(localization.finish, systemImage: "checkmark")
                        }
                    }
                }
            }
        }
    }

    private func navigation(next: Position) -> some View {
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
            }
        } label: {
            Text(screen.properties.button_text ?? localization.next)
        }
    }
}

extension ScreenView where Footer == EmptyView {
    init(
        form: Typeform.Form,
        screen: any Screen,
        responses: Responses,
        conclusion: @escaping (Conclusion) -> Void,
        @ViewBuilder header: @escaping () -> Header,
    ) {
        self.form = form
        self.screen = screen
        self.responses = responses
        self.conclusion = conclusion
        self.header = header
        footer = { Footer() }
    }
}

extension ScreenView where Header == EmptyView {
    init(
        form: Typeform.Form,
        screen: any Screen,
        responses: Responses,
        conclusion: @escaping (Conclusion) -> Void,
        @ViewBuilder footer: @escaping () -> Footer,
    ) {
        self.form = form
        self.screen = screen
        self.responses = responses
        self.conclusion = conclusion
        header = { Header() }
        self.footer = footer
    }
}

extension ScreenView where Footer == EmptyView, Header == EmptyView {
    init(
        form: Typeform.Form,
        screen: any Screen,
        responses: Responses,
        conclusion: @escaping (Conclusion) -> Void,
    ) {
        self.form = form
        self.screen = screen
        self.responses = responses
        self.conclusion = conclusion
        header = { Header() }
        footer = { Footer() }
    }
}

#Preview("Welcome Screen") {
    NavigationStack {
        ScreenView(
            form: .medicalIntake23,
            screen: WelcomeScreen.preview,
            responses: [:],
            conclusion: { _ in },
        )
    }
}

#Preview("Thank You Screen") {
    NavigationStack {
        ScreenView(
            form: .medicalIntake23,
            screen: EndingScreen.preview,
            responses: [:],
            conclusion: { _ in },
        )
    }
}
#endif
