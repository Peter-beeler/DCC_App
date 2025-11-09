import SwiftUI

extension Color {
    static let theme = Theme()

    // MARK: - Color Palette

    // Define primary and background colors from the design syntax
    static let primary = Color("primary")
    static let backgroundLight = Color(hex: "#f2f2f7")
    static let backgroundDark = Color(hex: "#101922")

    // Define card colors
    static let cardLight = Color(hex: "#ffffff")
    static let cardDark = Color(hex: "#1c2127")

    // Define text colors
    static let textLightPrimary = Color(hex: "#000000")
    static let textDarkPrimary = Color(hex: "#ffffff")
    static let textLightSecondary = Color(hex: "#6b7280")
    static let textDarkSecondary = Color(hex: "#9dabb9")

    // Define border colors
    static let borderLight = Color(hex: "#e5e7eb")
    static let borderDark = Color(hex: "#374151")

    // Define feedback colors
    static let success = Color(hex: "#34c759")
    static let danger = Color(hex: "#ff3b30")

    // Define additional colors from other screens
    static let accentBlue = Color(hex: "#007AFF")
    static let goGreen = Color(hex: "#34C759")
    static let cautionYellow = Color(hex: "#FFCC00")
    static let destructiveRed = Color(hex: "#FF3B30")

    // MARK: - Hex Initializer

    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")

        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        let r = Double((rgb & 0xFF0000) >> 16) / 255.0
        let g = Double((rgb & 0x00FF00) >> 8) / 255.0
        let b = Double(rgb & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}
