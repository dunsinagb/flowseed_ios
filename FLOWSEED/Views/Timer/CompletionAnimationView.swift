import SwiftUI

struct CompletionAnimationView: View {
    let seed: Seed?
    let onComplete: () -> Void

    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0
    @State private var rotation: Double = 0
    @State private var sparkleScale: CGFloat = 0

    var body: some View {
        ZStack {
            // Background
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .opacity(opacity)

            VStack(spacing: FlowseedSpacing.spacingXL) {
                // Sparkles
                ZStack {
                    ForEach(0..<8) { index in
                        Text("✨")
                            .font(.system(size: 30))
                            .offset(
                                x: cos(Double(index) * .pi / 4) * 80,
                                y: sin(Double(index) * .pi / 4) * 80
                            )
                            .scaleEffect(sparkleScale)
                    }

                    // Mascot
                    if let seed = seed {
                        MascotView(
                            stage: seed.stage,
                            color: seed.color,
                            size: 120
                        )
                        .scaleEffect(scale)
                        .rotationEffect(.degrees(rotation))
                    } else {
                        Text("🌱")
                            .font(.system(size: 100))
                            .scaleEffect(scale)
                    }
                }

                // Success message
                VStack(spacing: FlowseedSpacing.spacingS) {
                    Text("Mission Complete!")
                        .font(FlowseedTypography.title1())
                        .foregroundColor(.white)

                    Text("Great job! Your seed is proud of you 💚")
                        .font(FlowseedTypography.body())
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                }
                .opacity(opacity)
            }
        }
        .onAppear {
            animateEntry()
        }
    }

    private func animateEntry() {
        // Mascot scale and rotation
        withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) {
            scale = 1.2
        }

        withAnimation(.easeOut(duration: 0.4)) {
            opacity = 1
        }

        withAnimation(
            Animation
                .easeInOut(duration: 0.8)
                .repeatCount(2, autoreverses: true)
        ) {
            rotation = 10
        }

        // Sparkles
        withAnimation(
            Animation
                .easeOut(duration: 0.6)
                .delay(0.2)
        ) {
            sparkleScale = 1.0
        }

        // Scale back to normal
        withAnimation(
            Animation
                .spring(response: 0.5, dampingFraction: 0.7)
                .delay(0.8)
        ) {
            scale = 1.0
        }

        // Dismiss after animation
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            withAnimation(.easeOut(duration: 0.3)) {
                opacity = 0
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                onComplete()
            }
        }
    }
}
