import SwiftUI

struct ConfettiView: View {
    @State private var fall = false
    private let pieces = Array(0..<28)

    var body: some View {
        GeometryReader { geo in
            ZStack {
                ForEach(pieces, id: \.self) { i in
                    let x = CGFloat((i * 47) % 100) / 100 * geo.size.width
                    let delay = Double(i % 9) * 0.07
                    RoundedRectangle(cornerRadius: 1)
                        .fill([Color.yellow, .orange, .red, .pink][i % 4])
                        .frame(width: CGFloat(4 + i % 5), height: CGFloat(7 + i % 7))
                        .rotationEffect(.degrees(fall ? Double(i * 91) : 0))
                        .position(x: x, y: fall ? geo.size.height + 30 : -30)
                        .animation(.easeIn(duration: 1.5 + Double(i % 4) * 0.16).delay(delay), value: fall)
                }
            }
        }
        .allowsHitTesting(false)
        .onAppear { fall = true }
    }
}
