import SwiftUI

struct SwipeDownIndicator: View {
    @State private var animate = false

    var body: some View {
        ZStack {
            Image(systemName: "chevron.down")
                .offset(y: animate ? 9 : -3)
                .opacity(animate ? 0.15 : 0.8)

            Image(systemName: "chevron.down")
                .offset(y: animate ? 17 : 5)
                .opacity(animate ? 0.75 : 0.22)
        }
        .font(.system(size: 21, weight: .medium))
        .foregroundStyle(.white)
        .frame(height: 38)
        .onAppear { animate = true }
        .animation(.easeInOut(duration: 0.75).repeatForever(autoreverses: false), value: animate)
    }
}
