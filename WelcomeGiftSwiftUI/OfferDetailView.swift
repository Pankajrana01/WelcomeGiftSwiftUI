import SwiftUI

struct OfferDetailView: View {

    let offer: GiftOffer
    let onClose: () -> Void

    @State private var flip: Double = 88
    @State private var cardScale: CGFloat = 0.72
    @State private var contentVisible = false

    // MARK: - Confetti

    @State private var confettiVisible = false
    @State private var confettiID = UUID()
    @State private var confettiTask: Task<Void, Never>?

    // MARK: - Shine

    @State private var shineX: CGFloat = -220

    var body: some View {

        ZStack {

            GiftTheme.background
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: - Navigation

                HStack {

                    Button(action: onClose) {
                        Image(systemName: "xmark")
                            .font(.system(size: 19, weight: .bold))
                            .frame(width: 44, height: 44)
                            .background(
                                .white.opacity(0.06),
                                in: Circle()
                            )
                    }

                    Spacer()

                    Button("Help") { }
                        .font(
                            .system(
                                size: 14,
                                weight: .bold,
                                design: .rounded
                            )
                        )
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 17)

                Spacer()
                    .frame(height: 17)

                // MARK: - Gift Card

                ZStack {

                    GiftCardView(
                        offer: offer,
                        detail: true
                    )

                    // Moving light reflection

                    LinearGradient(
                        colors: [
                            .clear,
                            .white.opacity(0.34),
                            .clear
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(
                        width: 55,
                        height: 430
                    )
                    .rotationEffect(.degrees(18))
                    .offset(x: shineX)
                    .blendMode(.screen)
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 22
                        )
                    )
                }
                .scaleEffect(cardScale)
                .rotation3DEffect(
                    .degrees(flip),
                    axis: (
                        x: 0,
                        y: 1,
                        z: 0
                    ),
                    perspective: 0.65
                )
                .opacity(
                    flip > 82
                    ? 0.25
                    : 1
                )

                Spacer()
                    .frame(height: 25)

                // MARK: - Offer Information

                VStack(
                    alignment: .leading,
                    spacing: 15
                ) {

                    Text("Your welcome reward is ready")
                        .font(
                            .system(
                                size: 21,
                                weight: .black,
                                design: .rounded
                            )
                        )
                        .foregroundStyle(.white)

                    Text(
                        """
                        Unlock your cashback on the next eligible purchase. \
                        Your reward is linked to this welcome offer.
                        """
                    )
                    .font(
                        .system(
                            size: 13,
                            weight: .medium,
                            design: .rounded
                        )
                    )
                    .foregroundStyle(
                        .white.opacity(0.66)
                    )
                    .fixedSize(
                        horizontal: false,
                        vertical: true
                    )

                    // MARK: Info Chips

                    HStack(spacing: 10) {

                        infoChip(
                            "bolt.fill",
                            "Instant"
                        )

                        infoChip(
                            "calendar",
                            "Till 27 Jan 2027"
                        )

                        infoChip(
                            "checkmark.shield.fill",
                            "Secure"
                        )
                    }

                    Divider()
                        .overlay(
                            .white.opacity(0.10)
                        )

                    // MARK: How To Use

                    Text("How to avail cashback?")
                        .font(
                            .system(
                                size: 16,
                                weight: .bold,
                                design: .rounded
                            )
                        )
                        .foregroundStyle(
                            GiftTheme.gold
                        )

                    HStack(
                        alignment: .top,
                        spacing: 15
                    ) {

                        Text("01")
                            .font(
                                .system(
                                    size: 30,
                                    weight: .black,
                                    design: .rounded
                                )
                            )
                            .foregroundStyle(
                                .white.opacity(0.30)
                            )

                        VStack(
                            alignment: .leading,
                            spacing: 4
                        ) {

                            Text("Shop with your FamCard")
                                .font(
                                    .system(
                                        size: 15,
                                        weight: .bold,
                                        design: .rounded
                                    )
                                )
                                .foregroundStyle(.white)

                            Text(
                                """
                                Complete an eligible purchase and your \
                                cashback will be applied as per the offer.
                                """
                            )
                            .font(
                                .system(
                                    size: 12,
                                    weight: .medium,
                                    design: .rounded
                                )
                            )
                            .foregroundStyle(
                                .white.opacity(0.60)
                            )
                        }
                    }
                }
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )
                .padding(.horizontal, 22)
                .opacity(
                    contentVisible
                    ? 1
                    : 0
                )
                .offset(
                    y: contentVisible
                    ? 0
                    : 22
                )

                Spacer(minLength: 12)

                // MARK: - CTA

                Button("Use welcome offer") {

                }
                .font(
                    .system(
                        size: 16,
                        weight: .bold,
                        design: .rounded
                    )
                )
                .foregroundStyle(
                    Color.black.opacity(0.72)
                )
                .frame(maxWidth: .infinity)
                .frame(height: 55)
                .background(
                    LinearGradient(
                        colors: [
                            .yellow.opacity(0.92),
                            GiftTheme.gold
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .clipShape(Capsule())
                .shadow(
                    color: GiftTheme.gold.opacity(0.22),
                    radius: 14,
                    y: 7
                )
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
                .opacity(
                    contentVisible
                    ? 1
                    : 0
                )
            }

            // MARK: - Continuous Confetti

            if confettiVisible {

                ConfettiView()
                    .id(confettiID)
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
            }
        }
        .onAppear {

            startCardAnimation()

            startConfettiLoop()
        }
        .onDisappear {

            stopConfettiLoop()
        }
    }
}


// MARK: - Animations

private extension OfferDetailView {

    func startCardAnimation() {

        // MARK: Card Flip

        withAnimation(
            .spring(
                response: 0.72,
                dampingFraction: 0.70
            )
        ) {

            flip = 0
            cardScale = 1
        }

        // MARK: Shine

        withAnimation(
            .easeInOut(duration: 0.85)
            .delay(0.34)
        ) {

            shineX = 240
        }

        // MARK: Content Reveal

        DispatchQueue.main.asyncAfter(
            deadline: .now() + 0.52
        ) {

            withAnimation(
                .spring(
                    response: 0.48,
                    dampingFraction: 0.82
                )
            ) {

                contentVisible = true
            }
        }
    }
}


// MARK: - Confetti Loop

private extension OfferDetailView {

    func startConfettiLoop() {

        confettiTask?.cancel()

        confettiTask = Task {

            // Wait for card flip animation
            try? await Task.sleep(
                for: .milliseconds(380)
            )

            guard !Task.isCancelled else {
                return
            }

            await MainActor.run {

                confettiVisible = true
                confettiID = UUID()
            }

            // MARK: Continuous Loop

            while !Task.isCancelled {

                try? await Task.sleep(
                    for: .seconds(3)
                )

                guard !Task.isCancelled else {
                    break
                }

                await MainActor.run {

                    /*
                     Changing the ID recreates
                     ConfettiView and starts its
                     animation again.
                     */

                    confettiID = UUID()
                }
            }
        }
    }

    func stopConfettiLoop() {

        confettiTask?.cancel()

        confettiTask = nil

        confettiVisible = false
    }
}


// MARK: - Components

private extension OfferDetailView {

    func infoChip(
        _ icon: String,
        _ title: String
    ) -> some View {

        Label(
            title,
            systemImage: icon
        )
        .font(
            .system(
                size: 11,
                weight: .bold,
                design: .rounded
            )
        )
        .foregroundStyle(
            .white.opacity(0.82)
        )
        .padding(
            .horizontal,
            10
        )
        .padding(
            .vertical,
            8
        )
        .background(
            .white.opacity(0.07),
            in: Capsule()
        )
        .overlay {

            Capsule()
                .stroke(
                    .white.opacity(0.08),
                    lineWidth: 1
                )
        }
    }
}
