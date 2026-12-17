import SwiftUI

struct ActivationSlot: View {
    var progress: CGFloat
    var pulse = false

    var body: some View {
        ZStack(alignment: .top) {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [GiftTheme.gold.opacity(0.26 + progress * 0.28), .clear],
                        startPoint: .top, endPoint: .bottom
                    )
                )
                .frame(width: 150, height: 74)
                .blur(radius: 3)

            Capsule()
                .fill(
                    RadialGradient(
                        colors: [Color.yellow, GiftTheme.gold, GiftTheme.orange.opacity(0.2)],
                        center: .center, startRadius: 2, endRadius: 78
                    )
                )
                .frame(width: 145, height: 28)
                .blur(radius: pulse ? 5 : 2)
                .scaleEffect(pulse ? 1.10 : 0.94)
                .shadow(color: GiftTheme.gold.opacity(0.9), radius: pulse ? 26 : 15)
        }
        .frame(height: 80)
    }
}
