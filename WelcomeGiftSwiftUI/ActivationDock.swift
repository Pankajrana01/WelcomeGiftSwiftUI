import SwiftUI

struct ActivationDock: View {
    let isArmed: Bool
    let progress: CGFloat
    let pulse: Bool
    @State private var flameRise = false

    var body: some View {
        ZStack(alignment: .top) {
            Rectangle()
                .fill(Color.white.opacity(0.05))
                .frame(height: 1)

            Rectangle()
                .fill(LinearGradient(colors: [Color.white.opacity(0.035), .clear],
                                     startPoint: .top, endPoint: .bottom))
                .frame(maxWidth: .infinity)
                .frame(height: 64)

            RoundedRectangle(cornerRadius: 15, style: .continuous)
                .fill(Color.black.opacity(0.22))
                .frame(width: 154, height: 45)
                .offset(y: -3)

            if isArmed {
                // Warm translucent "wood flame" / heat rising upward.
                ZStack {
                    ForEach(0..<4, id: \.self) { i in
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        GiftTheme.gold.opacity(0.0),
                                        GiftTheme.orange.opacity(0.12),
                                        GiftTheme.gold.opacity(0.22),
                                        .clear
                                    ],
                                    startPoint: .bottom,
                                    endPoint: .top
                                )
                            )
                            .frame(width: CGFloat(24 + i * 10), height: CGFloat(54 + i * 9))
                            .blur(radius: CGFloat(8 + i * 2))
                            .offset(
                                x: CGFloat(i - 2) * 20,
                                y: flameRise ? CGFloat(-44 - i * 7) : -8
                            )
                            .opacity(flameRise ? 0.08 : 0.42)
                            .scaleEffect(x: flameRise ? 0.65 : 1.05,
                                         y: flameRise ? 1.28 : 0.75,
                                         anchor: .bottom)
                            .animation(
                                .easeOut(duration: 1.15 + Double(i) * 0.13)
                                    .repeatForever(autoreverses: false)
                                    .delay(Double(i) * 0.11),
                                value: flameRise
                            )
                    }
                }
                .offset(y: -8)
                .allowsHitTesting(false)

                RoundedRectangle(cornerRadius: 15, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 1.0, green: 0.69, blue: 0.10).opacity(0.46),
                                GiftTheme.orange.opacity(0.25),
                                Color.black.opacity(0.10)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay {
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(GiftTheme.gold.opacity(0.32), lineWidth: 1)
                    }
                    .frame(width: 154, height: 43)
                    .offset(y: -4)
                    .scaleEffect(pulse ? 1.025 : 1)
                    .shadow(color: GiftTheme.gold.opacity(0.20 + progress * 0.12),
                            radius: pulse ? 15 : 9)
                    .transition(.opacity.combined(with: .scale(scale: 0.9)))
            }
        }
        .frame(height: 64)
        .animation(.spring(response: 0.35, dampingFraction: 0.72), value: isArmed)
        .onAppear { flameRise = true }
    }
}
