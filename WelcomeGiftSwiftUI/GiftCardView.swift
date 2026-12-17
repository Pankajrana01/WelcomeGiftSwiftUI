import SwiftUI

struct GiftCardView: View {
    let offer: GiftOffer
    var detail = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: detail ? 24 : 16, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: offer.colors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            // Premium depth / highlight
            LinearGradient(
                colors: [.white.opacity(0.20), .clear, .black.opacity(0.12)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .clipShape(RoundedRectangle(cornerRadius: detail ? 24 : 16))

            RoundedRectangle(cornerRadius: detail ? 24 : 16)
                .stroke(.white.opacity(detail ? 0.25 : 0.18), lineWidth: 1)

            if detail { detailContent } else { compactContent }
        }
        .frame(
            width: detail ? 300 : 166,
            height: detail ? 414 : 224
        )
        .shadow(
            color: .black.opacity(detail ? 0.30 : 0.22),
            radius: detail ? 22 : 12,
            y: detail ? 15 : 8
        )
    }

    private var compactContent: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 7) {
                Image(systemName: offer.accentSymbol)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(.white.opacity(0.94))
                    .frame(width: 30, height: 30)
                    .background(.white.opacity(0.14), in: Circle())
                    .fixedSize()

                Text(offer.brand.uppercased())
                    .font(.system(size: 12.5, weight: .black, design: .rounded))
                    .tracking(0.45)
                    .foregroundStyle(.white.opacity(0.96))
                    .lineLimit(1)
                    .minimumScaleFactor(0.68)
                    .allowsTightening(true)
                    .layoutPriority(1)
                
                Spacer(minLength: 0)
            }

            Spacer(minLength: 5)

            Text(offer.percent)
                .font(.system(size: 35, weight: .black, design: .rounded))
                .tracking(-1.4)
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.82)

            Text(offer.line1.capitalized)
                .font(.system(size: 15.5, weight: .bold, design: .rounded))
                .foregroundStyle(.white.opacity(0.96))
                .lineLimit(1)
                .minimumScaleFactor(0.82)
                .padding(.top, 1)

            Text(offer.line2)
                .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                .foregroundStyle(.white.opacity(0.76))
                .lineLimit(1)
                .minimumScaleFactor(0.76)
                .padding(.top, 3)

            Spacer(minLength: 5)

            HStack(spacing: 5) {
                Image(systemName: "bolt.fill")
                    .font(.system(size: 8, weight: .bold))

                Text("WELCOME REWARD")
                    .font(.system(size: 8.2, weight: .black, design: .rounded))
                    .tracking(0.35)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
            }
            .foregroundStyle(.white.opacity(0.72))

            Text("Unlock on your next purchase")
                .font(.system(size: 8.5, weight: .medium, design: .rounded))
                .foregroundStyle(.white.opacity(0.54))
                .lineLimit(1)
                .minimumScaleFactor(0.72)
                .padding(.top, 3)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 13)
    }

    private var detailContent: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 10) {
                Image(systemName: offer.accentSymbol)
                    .font(.system(size: 19, weight: .bold))
                    .frame(width: 38, height: 38)
                    .background(.white.opacity(0.16), in: Circle())

                VStack(alignment: .leading, spacing: 2) {
                    Text(offer.brand.uppercased())
                        .font(.system(size: 18, weight: .black, design: .rounded))
                        .tracking(1.6)
                    Text("WELCOME EXCLUSIVE")
                        .font(.system(size: 9, weight: .bold, design: .rounded))
                        .tracking(1.2)
                        .foregroundStyle(.white.opacity(0.62))
                }

                Spacer()

                Image(systemName: "sparkles")
                    .font(.system(size: 24, weight: .bold))
            }
            .foregroundStyle(.white)

            Spacer()

            Text("GET")
                .font(.system(size: 12, weight: .black, design: .rounded))
                .tracking(2)
                .foregroundStyle(.white.opacity(0.62))

            Text(offer.percent)
                .font(.system(size: 65, weight: .black, design: .rounded))
                .tracking(-3)
                .foregroundStyle(.white)

            Text(offer.line1.uppercased())
                .font(.system(size: 21, weight: .black, design: .rounded))
                .tracking(1.5)
                .foregroundStyle(.white.opacity(0.96))

            Text(offer.line2)
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(.white.opacity(0.80))
                .padding(.top, 5)

            HStack(spacing: 7) {
                miniPill("bolt.fill", "Instant")
                miniPill("checkmark.seal.fill", "Verified")
            }
            .padding(.top, 14)

            Spacer()

            Divider().overlay(.white.opacity(0.18))

            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("VALID UNTIL")
                        .font(.system(size: 9, weight: .black))
                        .tracking(1.2)
                        .foregroundStyle(.white.opacity(0.55))
                    Text("27 JAN 2027")
                        .font(.system(size: 15, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("REWARD TYPE")
                        .font(.system(size: 9, weight: .black))
                        .tracking(1.1)
                        .foregroundStyle(.white.opacity(0.55))
                    Text("Cashback")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                }
            }
            .padding(.top, 13)
        }
        .padding(22)
    }

    private func miniPill(_ icon: String, _ title: String) -> some View {
        Label(title, systemImage: icon)
            .font(.system(size: 10, weight: .bold, design: .rounded))
            .foregroundStyle(.white.opacity(0.88))
            .padding(.horizontal, 9)
            .padding(.vertical, 6)
            .background(.white.opacity(0.12), in: Capsule())
    }
}
