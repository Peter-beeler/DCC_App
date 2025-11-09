import SwiftUI

struct Theme {
    // MARK: - Color Palette

    // Define primary and background colors from the design syntax
    static let primary = Color("primary")
    static let backgroundLight = Color("background-light")
    static let backgroundDark = Color("background-dark")

    // Define card colors
    static let cardLight = Color("card-light")
    static let cardDark = Color("card-dark")

    // Define text colors
    static let textLightPrimary = Color("text-light-primary")
    static let textDarkPrimary = Color("text-dark-primary")
    static let textLightSecondary = Color("text-light-secondary")
    static let textDarkSecondary = Color("text-dark-secondary")

    // Define border colors
    static let borderLight = Color("border-light")
    static let borderDark = Color("border-dark")

    // Define feedback colors
    static let success = Color("success")
    static let danger = Color("danger")

    // Define additional colors from other screens
    static let accentBlue = Color("accent-blue")
    static let goGreen = Color("go-green")
    static let cautionYellow = Color("caution-yellow")
    static let destructiveRed = Color("destructive-red")

    // MARK: - Font Styles

    static func displayFont(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        return .custom("SpaceGrotesk-Regular", size: size).weight(weight)
    }
}
