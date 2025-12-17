import SwiftUI

struct MascotView: View {
    let stage: SeedStage
    let color: SeedColor
    let size: CGFloat

    @State private var isAnimating = false

    var body: some View {
        ZStack {
            // Background glow
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color(hex: color.primaryColor).opacity(0.2),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: 0,
                        endRadius: size * 0.6
                    )
                )
                .frame(width: size * 1.2, height: size * 1.2)
                .scaleEffect(isAnimating ? 1.1 : 0.9)

            // Mascot body
            mascotBody
                .frame(width: size, height: size)
                .offset(y: isAnimating ? -5 : 5)
        }
        .onAppear {
            withAnimation(
                Animation
                    .easeInOut(duration: 2.0)
                    .repeatForever(autoreverses: true)
            ) {
                isAnimating = true
            }
        }
    }

    @ViewBuilder
    private var mascotBody: some View {
        switch stage {
        case .seedling:
            seedlingView
        case .sprout:
            sproutView
        case .sapling:
            saplingView
        case .budling:
            budlingView
        case .bloomie:
            bloomieView
        case .flourish:
            flourishView
        }
    }

    // MARK: - Stage Views

    private var seedlingView: some View {
        ZStack {
            // Seed body
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(hex: color.primaryColor).opacity(0.8),
                            Color(hex: color.primaryColor)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size * 0.7, height: size * 0.7)

            // Eyes
            HStack(spacing: size * 0.15) {
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.12, height: size * 0.12)
                    .overlay(
                        Circle()
                            .fill(Color.neutralGray900)
                            .frame(width: size * 0.06, height: size * 0.06)
                    )

                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.12, height: size * 0.12)
                    .overlay(
                        Circle()
                            .fill(Color.neutralGray900)
                            .frame(width: size * 0.06, height: size * 0.06)
                    )
            }
            .offset(y: -size * 0.08)

            // Smile
            Path { path in
                path.addArc(
                    center: CGPoint(x: size * 0.35, y: size * 0.42),
                    radius: size * 0.15,
                    startAngle: .degrees(0),
                    endAngle: .degrees(180),
                    clockwise: false
                )
            }
            .stroke(Color.neutralGray900, lineWidth: 2)
        }
    }

    private var sproutView: some View {
        ZStack {
            // Seed body
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(hex: color.primaryColor).opacity(0.8),
                            Color(hex: color.primaryColor)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size * 0.6, height: size * 0.6)
                .offset(y: size * 0.1)

            // First leaf
            Ellipse()
                .fill(Color.flowseedPrimary)
                .frame(width: size * 0.3, height: size * 0.15)
                .rotationEffect(.degrees(-30))
                .offset(x: -size * 0.15, y: -size * 0.2)

            // Eyes
            HStack(spacing: size * 0.12) {
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.1, height: size * 0.1)
                    .overlay(
                        Circle()
                            .fill(Color.neutralGray900)
                            .frame(width: size * 0.05, height: size * 0.05)
                    )

                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.1, height: size * 0.1)
                    .overlay(
                        Circle()
                            .fill(Color.neutralGray900)
                            .frame(width: size * 0.05, height: size * 0.05)
                    )
            }
            .offset(y: size * 0.05)
        }
    }

    private var saplingView: some View {
        ZStack {
            // Stem
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.flowseedPrimary.opacity(0.8))
                .frame(width: size * 0.15, height: size * 0.5)
                .offset(y: size * 0.15)

            // Seed/bulb at bottom
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(hex: color.primaryColor).opacity(0.8),
                            Color(hex: color.primaryColor)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size * 0.45, height: size * 0.45)
                .offset(y: size * 0.3)

            // Two leaves
            Group {
                Ellipse()
                    .fill(Color.flowseedPrimary)
                    .frame(width: size * 0.35, height: size * 0.18)
                    .rotationEffect(.degrees(-35))
                    .offset(x: -size * 0.25, y: -size * 0.05)

                Ellipse()
                    .fill(Color.flowseedPrimary)
                    .frame(width: size * 0.35, height: size * 0.18)
                    .rotationEffect(.degrees(35))
                    .offset(x: size * 0.25, y: size * 0.05)
            }

            // Eyes on bulb
            HStack(spacing: size * 0.1) {
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.08, height: size * 0.08)
                    .overlay(
                        Circle()
                            .fill(Color.neutralGray900)
                            .frame(width: size * 0.04, height: size * 0.04)
                    )

                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.08, height: size * 0.08)
                    .overlay(
                        Circle()
                            .fill(Color.neutralGray900)
                            .frame(width: size * 0.04, height: size * 0.04)
                    )
            }
            .offset(y: size * 0.25)
        }
    }

    private var budlingView: some View {
        // Placeholder for budling stage
        Text("🌿")
            .font(.system(size: size * 0.8))
    }

    private var bloomieView: some View {
        // Placeholder for bloomie stage
        Text("🌸")
            .font(.system(size: size * 0.8))
    }

    private var flourishView: some View {
        // Placeholder for flourish stage
        Text("🌺")
            .font(.system(size: size * 0.8))
    }
}
