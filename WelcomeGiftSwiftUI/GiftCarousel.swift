import SwiftUI

struct GiftCarousel: View {
    let offers: [GiftOffer]
    @Binding var selection: Int
    var hideSelectedCard = false

    var body: some View {
        GeometryReader { geo in
            ScrollView(.horizontal) {
                LazyHStack(spacing: 28) {
                    ForEach(Array(offers.enumerated()), id: \.element.id) { index, offer in
                        GiftCardView(offer: offer)
                            .id(index)
                            .opacity(index == selection && hideSelectedCard ? 0 : 1)
                            .scrollTransition(.interactive, axis: .horizontal) { content, phase in
                                content
                                    .scaleEffect(phase.isIdentity ? 1 : 0.88)
                                    .rotationEffect(.degrees(phase.value * 6))
                                    .offset(y: abs(phase.value) * 7)
                            }
                    }
                }
                .scrollTargetLayout()
            }
            .contentMargins(.horizontal, max(0, (geo.size.width - 166) / 2), for: .scrollContent)
            .scrollIndicators(.hidden)
            .scrollTargetBehavior(.viewAligned(limitBehavior: .always))
            .scrollPosition(
                id: Binding<Int?>(
                    get: { selection },
                    set: { newValue in
                        if let value = newValue { selection = value }
                    }
                )
            )
            .scrollDisabled(hideSelectedCard)
        }
        .frame(height: 250)
    }
}
