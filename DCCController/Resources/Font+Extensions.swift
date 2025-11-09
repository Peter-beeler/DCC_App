import SwiftUI

extension Font {
    static func spaceGrotesk(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        let fontName: String
        switch weight {
        case .bold:
            fontName = "SpaceGrotesk-Bold"
        case .medium:
            fontName = "SpaceGrotesk-Medium"
        case .regular:
            fontName = "SpaceGrotesk-Regular"
        // Add other weights if available in the project
        default:
            fontName = "SpaceGrotesk-Regular"
        }
        return .custom(fontName, size: size)
    }
}
