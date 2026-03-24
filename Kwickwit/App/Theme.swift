import SwiftUI

enum Theme {
    static let background = Color(hex: "0c0e10")
    static let surface = Color(hex: "161b22")
    static let surfaceContainer = Color(hex: "21262d")
    static let primary = Color(hex: "00E5FF")
    static let secondary = Color(hex: "FF3D00")
    static let tertiary = Color(hex: "FFD600")
    static let onSurface = Color(hex: "f0f6fc")
    static let onSurfaceVariant = Color(hex: "8b949e")

    static let headlineFont = "PlusJakartaSans-ExtraBold"
    static let bodyFont = "BeVietnamPro-Medium"

    // Fallbacks to system fonts if custom fonts aren't bundled
    static func font(size: CGFloat, weight: Font.Weight = .regular, design: Font.Design = .default) -> Font {
        return .system(size: size, weight: weight, design: design)
    }

    static func headline(size: CGFloat) -> Font {
        return .system(size: size, weight: .black, design: .rounded)
    }

    static func body(size: CGFloat) -> Font {
        return .system(size: size, weight: .bold, design: .default)
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct ChunkyButtonStyle: ButtonStyle {
    let color: Color
    let borderColor: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .background(color)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(borderColor, lineWidth: 8)
                    .offset(y: 4)
                    .mask(RoundedRectangle(cornerRadius: 16).offset(y: 4))
            )
            .offset(y: configuration.isPressed ? 4 : 0)
            .animation(.interactiveSpring(), value: configuration.isPressed)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
    }
}
