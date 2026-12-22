#if canImport(SwiftUI)
import SwiftUI

extension EnvironmentValues {
    @Entry var buttonConfiguration: Settings.Button = Settings.Button()
    @Entry var callToActionConfiguration: Settings.CallToAction = Settings.CallToAction()
    @Entry var checkboxConfiguration: Settings.Checkbox = Settings.Checkbox()
    @Entry var fieldConfiguration: Settings.Field = Settings.Field()
    @Entry var localizationConfiguration: LocalizationConfiguration = LocalizationConfiguration()
    @Entry var presentationConfiguration: PresentationConfiguration = PresentationConfiguration()
    @Entry var radioConfiguration: Settings.Radio = Settings.Radio()
    @Entry var ratingConfiguration: Settings.Rating = Settings.Rating()
    @Entry var typographyConfiguration: Settings.Typography = Settings.Typography()
    @Entry var uploadConfiguration: Settings.Upload = Settings.Upload()
}
#endif
