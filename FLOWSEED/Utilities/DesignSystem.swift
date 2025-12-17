import SwiftUI

// MARK: - Colors
extension Color {
    // Primary Colors
    static let flowseedPrimary = Color(hex: "#6CCF88")
    static let flowseedPrimaryLight = Color(hex: "#A8EDC6")
    static let flowseedPrimaryLighter = Color(hex: "#D7F8E4")

    // Pastels
    static let pastelMint = Color(hex: "#D9FFF1")
    static let pastelPink = Color(hex: "#FFE5F1")
    static let pastelLavender = Color(hex: "#E8E3F3")
    static let pastelPeach = Color(hex: "#FFF0E5")
    static let pastelSky = Color(hex: "#E5F5FF")

    // Accent Colors
    static let accentPink = Color(hex: "#FFB3D9")
    static let accentLavender = Color(hex: "#C7B8EA")
    static let accentPeach = Color(hex: "#FFD4B8")
    static let accentSky = Color(hex: "#B8E3FF")

    // Neutrals
    static let neutralGray900 = Color(hex: "#1A1A1A")
    static let neutralGray800 = Color(hex: "#2D2D2D")
    static let neutralGray700 = Color(hex: "#4A4A4A")
    static let neutralGray600 = Color(hex: "#6B6B6B")
    static let neutralGray500 = Color(hex: "#8C8C8C")
    static let neutralGray400 = Color(hex: "#ADADAD")
    static let neutralGray300 = Color(hex: "#CFCFCF")
    static let neutralGray200 = Color(hex: "#E8E8E8")
    static let neutralGray100 = Color(hex: "#F5F5F5")
    static let neutralGray50 = Color(hex: "#FAFAFA")

    // Helper initializer for hex colors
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
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Gradients
struct FlowseedGradients {
    static let mintBloom = LinearGradient(
        colors: [
            Color(hex: "#D9FFF1"),
            Color(hex: "#A8EDC6"),
            Color(hex: "#6CCF88")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let pinkPetal = LinearGradient(
        colors: [
            Color(hex: "#FFE5F1"),
            Color(hex: "#FFD4E5"),
            Color(hex: "#FFB3D9")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let lavenderHaze = LinearGradient(
        colors: [
            Color(hex: "#E8E3F3"),
            Color(hex: "#D9D0EA"),
            Color(hex: "#C7B8EA")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let peachGlow = LinearGradient(
        colors: [
            Color(hex: "#FFF0E5"),
            Color(hex: "#FFE5D4"),
            Color(hex: "#FFD4B8")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let skyDream = LinearGradient(
        colors: [
            Color(hex: "#E5F5FF"),
            Color(hex: "#D4EDFF"),
            Color(hex: "#B8E3FF")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static func gradient(for color: SeedColor) -> LinearGradient {
        switch color {
        case .mint:
            return mintBloom
        case .pink:
            return pinkPetal
        case .lavender:
            return lavenderHaze
        case .peach:
            return peachGlow
        case .sky:
            return skyDream
        }
    }
}

// MARK: - Typography
struct FlowseedTypography {
    // Font Sizes
    static let size3XS: CGFloat = 10
    static let size2XS: CGFloat = 12
    static let sizeXS: CGFloat = 13
    static let sizeS: CGFloat = 14
    static let sizeM: CGFloat = 16
    static let sizeL: CGFloat = 18
    static let sizeXL: CGFloat = 20
    static let size2XL: CGFloat = 28
    static let size3XL: CGFloat = 32
    static let size4XL: CGFloat = 40

    // Font Weights
    static let weightRegular: Font.Weight = .regular
    static let weightMedium: Font.Weight = .medium
    static let weightSemibold: Font.Weight = .semibold
    static let weightBold: Font.Weight = .bold

    // Predefined Text Styles
    static func largeTitle() -> Font {
        return .system(size: size3XL, weight: weightBold, design: .rounded)
    }

    static func title1() -> Font {
        return .system(size: size2XL, weight: weightBold, design: .rounded)
    }

    static func title2() -> Font {
        return .system(size: sizeXL, weight: weightSemibold, design: .rounded)
    }

    static func title3() -> Font {
        return .system(size: sizeL, weight: weightSemibold, design: .rounded)
    }

    static func body() -> Font {
        return .system(size: sizeM, weight: weightRegular, design: .rounded)
    }

    static func bodyMedium() -> Font {
        return .system(size: sizeM, weight: weightMedium, design: .rounded)
    }

    static func callout() -> Font {
        return .system(size: sizeS, weight: weightRegular, design: .rounded)
    }

    static func caption() -> Font {
        return .system(size: size2XS, weight: weightRegular, design: .rounded)
    }
}

// MARK: - Spacing
struct FlowseedSpacing {
    static let spacing5XS: CGFloat = 2
    static let spacing4XS: CGFloat = 4
    static let spacing3XS: CGFloat = 6
    static let spacing2XS: CGFloat = 8
    static let spacingXS: CGFloat = 12
    static let spacingS: CGFloat = 16
    static let spacingM: CGFloat = 20
    static let spacingL: CGFloat = 24
    static let spacingXL: CGFloat = 32
    static let spacing2XL: CGFloat = 48
    static let spacing3XL: CGFloat = 64
    static let spacing4XL: CGFloat = 128
}

// MARK: - Border Radius
struct FlowseedRadius {
    static let small: CGFloat = 2
    static let base: CGFloat = 4
    static let medium: CGFloat = 8
    static let large: CGFloat = 12
    static let xl: CGFloat = 16
    static let xxl: CGFloat = 24
    static let xxxl: CGFloat = 40
}

// MARK: - Shadows
extension View {
    func flowseedShadow(_ style: FlowseedShadowStyle = .ambient) -> some View {
        switch style {
        case .ambient:
            return self.shadow(color: Color.black.opacity(0.06), radius: 12, x: 0, y: 4)
        case .floating:
            return self.shadow(color: Color.black.opacity(0.12), radius: 16, x: 0, y: 6)
        case .elevated:
            return self.shadow(color: Color.black.opacity(0.18), radius: 24, x: 0, y: 8)
        }
    }
}

enum FlowseedShadowStyle {
    case ambient
    case floating
    case elevated
}
