//
//  WelcomeGiftSwiftUIApp.swift
//  WelcomeGiftSwiftUI
//
//  Created by Pankaj Rana on 12/09/26.
//

import SwiftUI
import UIKit

struct WelcomeGiftView: View {
    private let offers = GiftOffer.samples

    @State private var selection = 0
    @State private var phase: Phase = .choosing

    // Activation state: browsing/selection alone never changes this.
    @State private var isArmed = false
    @State private var floatingDragY: CGFloat = 0
    @State private var floatingScale: CGFloat = 1
    @State private var floatingOpacity: CGFloat = 1
    @State private var slotPulse = false
    @State private var activationText = false
    @State private var atmRotationX: Double = 0
    @State private var cardBlur: CGFloat = 0
    @State private var atmVisibleHeight: CGFloat = 224

    private enum Phase { case choosing, sinking, activating, detail }

    private var dragProgress: CGFloat {
        min(max(floatingDragY / 150, 0), 1)
    }

    private var showFloatingCard: Bool {
        isArmed || phase == .sinking
    }

    var body: some View {
        ZStack {
            GiftTheme.background.ignoresSafeArea()

            RadialGradient(
                colors: [GiftTheme.gold.opacity(0.09), .clear],
                center: UnitPoint(x: 0.5, y: 0.58),
                startRadius: 0, endRadius: 310
            )
            .ignoresSafeArea()

            switch phase {
            case .detail:
                OfferDetailView(offer: offers[selection]) {
                    resetActivation()
                    withAnimation { phase = .choosing }
                }
            case .activating:
                activatingScreen
            default:
                chooser
            }
        }
    }

    private var chooser: some View {
        VStack(spacing: 10) {
            //header

            Spacer()

            Image(systemName: "gift.fill")
                .font(.system(size: 50, weight: .heavy))
                .foregroundStyle(
                    LinearGradient(colors: [.red, .orange, .yellow],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .shadow(color: .orange.opacity(0.50), radius: 11)

            Text("Choose your\nwelcome gift")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)
                .lineSpacing(-1)
                .padding(.top, 9)

            Spacer().frame(height: 24)

            ZStack {
                // Fixed border. Scrolling only chooses which card is centered.
                selectionFrame

                GiftCarousel(
                    offers: offers,
                    selection: $selection,
                    hideSelectedCard: showFloatingCard
                )

                if showFloatingCard {
                    GiftCardView(offer: offers[selection])
                        .mask(alignment: .top) {
                            Rectangle()
                                .frame(width: 190, height: atmVisibleHeight)
                        }
                        .scaleEffect(floatingScale)
                        .offset(y: floatingDragY)
                        .opacity(floatingOpacity)
                        .shadow(color: GiftTheme.gold.opacity(0.42), radius: 16, y: 8)
                        .zIndex(50)
                        .allowsHitTesting(false)
                }

                // IMPORTANT:
                // There is no normal DragGesture here.
                // The selected card can enter activation mode ONLY when this
                // LongPressGesture succeeds.
                // ATM mouth is deliberately in FRONT of the floating card.
                // When released, the card travels behind this mouth so it looks
                // physically swallowed by a machine rather than faded/shrunk.
                if isArmed || phase == .sinking {
                    ZStack {
                        RoundedRectangle(cornerRadius: 13, style: .continuous)
                            .fill(Color.black.opacity(0.30))
                            .frame(width: 176, height: 34)
                            .shadow(color: GiftTheme.gold.opacity(0.18), radius: 13)

                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color.white.opacity(0.16),
                                        GiftTheme.gold.opacity(0.32),
                                        GiftTheme.orange.opacity(0.18),
                                        Color.black.opacity(0.22)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: 158, height: 20)

                        Capsule()
                            .fill(Color.black.opacity(0.62))
                            .frame(width: 138, height: 7)
                            .offset(y: 2)
                    }
                    .offset(y: 206)
                    .zIndex(90)
                    .allowsHitTesting(false)
                }

                Color.clear
                    .contentShape(RoundedRectangle(cornerRadius: 16))
                    .frame(width: 178, height: 238)
                    .onLongPressGesture(
                        minimumDuration: 0.32,
                        maximumDistance: 16,
                        pressing: { pressing in
                            // Do not arm on finger-down. Arm only in perform closure.
                            if !pressing && !isArmed && phase == .choosing {
                                // A released short tap does nothing.
                            }
                        },
                        perform: {
                            armSelectedCard()
                        }
                    )
                    .zIndex(60)
            }
            .frame(height: 250)
            .zIndex(20)

            // Drag is attached only after long press has armed the card.
            // This overlay covers the path from card -> arrow -> capsule.
            .overlay {
                if isArmed {
                    Color.clear
                        .contentShape(Rectangle())
                        .frame(height: 430)
                        .offset(y: 90)
                        .gesture(armedDragGesture)
                        .zIndex(100)
                }
            }

            VStack(spacing: 0) {
                SwipeDownIndicator()
                    .opacity(isArmed ? 1 : 0.72)
                    .scaleEffect(isArmed ? 1.08 : 1)
                    .padding(.top, 0)

                ActivationDock(
                    isArmed: isArmed,
                    progress: dragProgress,
                    pulse: slotPulse
                )
                .padding(.top, 4)

                Spacer().frame(height: 47)

                Text(dragProgress > 0.64
                     ? "Release to activate offer"
                     : "Drag down to activate offer")
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(isArmed ? GiftTheme.gold.opacity(0.92) : .white.opacity(0.70))

                VStack(spacing: 8) {
                    Text("Pick one. Make it yours.")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.72))

                    Text("Long press your favourite reward, then slide it into the glow to unlock your welcome benefit.")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.42))
                        .lineSpacing(3)
                        .frame(maxWidth: 300)
                }
                .padding(.top, 22)
            }

            Spacer(minLength: 20)
        }
    }

    private var selectionFrame: some View {
        RoundedRectangle(cornerRadius: 18, style: .continuous)
            .stroke(
                LinearGradient(
                    colors: [
                        GiftTheme.gold.opacity(isArmed ? 1.0 : 0.80),
                        .white.opacity(0.50),
                        GiftTheme.gold.opacity(isArmed ? 0.90 : 0.70)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ),
                lineWidth: isArmed ? 3.0 : 2.0
            )
            .frame(width: 176, height: 234)

            // Tight golden glow around border
            .shadow(
                color: GiftTheme.gold.opacity(isArmed ? 0.65 : 0.28),
                radius: isArmed ? 8 : 5,
                x: 0,
                y: 0
            )

            // Soft ambient glow
            .shadow(
                color: GiftTheme.gold.opacity(isArmed ? 0.32 : 0.14),
                radius: isArmed ? 20 : 12,
                x: 0,
                y: 4
            )

            // Dark depth shadow
            .shadow(
                color: .black.opacity(0.45),
                radius: 14,
                x: 0,
                y: 10
            )

            .animation(
                .easeInOut(duration: 0.22),
                value: isArmed
            )
    }

    private var header: some View {
        HStack {
            Button { } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .bold))
                    .frame(width: 44, height: 44)
            }
            Spacer()
            Button("T&Cs") { }
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .frame(height: 44)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16)
        .padding(.top, 3)
    }

    private func armSelectedCard() {
        guard phase == .choosing, !isArmed else { return }

        UIImpactFeedbackGenerator(style: .medium).impactOccurred()

        // This is the ONLY point where the card becomes activated/armed.
        isArmed = true
        slotPulse = true
        floatingOpacity = 1
        floatingDragY = 0
        floatingScale = 0.96
        atmRotationX = 0
        cardBlur = 0
        atmVisibleHeight = 224

        withAnimation(.spring(response: 0.30, dampingFraction: 0.62)) {
            floatingScale = 1.075
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.17) {
            guard isArmed else { return }
            withAnimation(.spring(response: 0.24, dampingFraction: 0.72)) {
                floatingScale = 1.045
            }
        }
    }

    private var armedDragGesture: some Gesture {
        DragGesture(minimumDistance: 2)
            .onChanged { value in
                guard isArmed, phase == .choosing else { return }

                // Only downward movement activates.
                guard value.translation.height > 0 else { return }

                let raw = value.translation.height
                floatingDragY = raw <= 165
                    ? raw
                    : 165 + (raw - 165) * 0.22

                if dragProgress > 0.60 {
                    slotPulse = true
                }
            }
            .onEnded { value in
                guard isArmed, phase == .choosing else { return }

                let shouldActivate =
                    floatingDragY > 102 ||
                    value.predictedEndTranslation.height > 138

                if shouldActivate {
                    activateOffer()
                } else {
                    // Long press remains armed after an incomplete pull, matching
                    // the visual "selected/activated" state. Card springs to center.
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.68)) {
                        floatingDragY = 0
                        floatingScale = 1.045
                    }
                }
            }
    }

    private func activateOffer() {
        phase = .sinking
        UINotificationFeedbackGenerator().notificationOccurred(.success)

        // At release the card is already near the ATM mouth.
        // Keep its size and orientation unchanged.
        let releaseY = max(floatingDragY, 96)

        withAnimation(.easeOut(duration: 0.10)) {
            floatingDragY = releaseY
            floatingScale = 1.045
        }

        // Small pause: the slot "grabs" the card.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.11) {
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred()

            // Motor intake. Card moves vertically behind the foreground slot.
            // At the same time we crop from the BOTTOM upward. This is the key
            // ATM effect: the visible top portion becomes shorter and shorter.
            withAnimation(.timingCurve(0.45, 0.0, 0.55, 1.0, duration: 0.72)) {
                floatingDragY = releaseY + 118
                floatingScale = 1.045
                atmVisibleHeight = 72
            }
        }

        // Last exposed strip is pulled into the slot.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.73) {
            UIImpactFeedbackGenerator(style: .soft).impactOccurred()

            withAnimation(.easeIn(duration: 0.26)) {
                floatingDragY = releaseY + 150
                atmVisibleHeight = 2
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.02) {
            floatingOpacity = 0
            phase = .activating
            isArmed = false
            floatingDragY = 0
            floatingScale = 1
            floatingOpacity = 1
            atmVisibleHeight = 224
            atmRotationX = 0
            cardBlur = 0
            slotPulse = false

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.10) {
                withAnimation(.spring(response: 0.45, dampingFraction: 0.72)) {
                    activationText = true
                }
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.50) {
                phase = .detail
            }
        }
    }

    private func resetActivation() {
        isArmed = false
        floatingDragY = 0
        floatingScale = 1
        floatingOpacity = 1
        atmRotationX = 0
        cardBlur = 0
        atmVisibleHeight = 224
        slotPulse = false
        activationText = false
    }

    private var activatingScreen: some View {
        VStack(spacing: 0) {
            header
            Spacer()

            Image(systemName: "gift.fill")
                .font(.system(size: 31, weight: .heavy))
                .foregroundStyle(
                    LinearGradient(colors: [.red, .orange, .yellow],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .symbolEffect(.bounce, options: .repeating.speed(0.75))

            Text("Activating the\noffer for you..!")
                .font(.system(size: 25, weight: .heavy, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundStyle(GiftTheme.gold)
                .padding(.top, 13)
                .scaleEffect(activationText ? 1 : 0.88)
                .opacity(activationText ? 1 : 0)

            Spacer().frame(height: 105)

            ActivationDock(isArmed: true, progress: 1, pulse: true)
                .phaseAnimator([false, true]) { view, active in
                    view.scaleEffect(active ? 1.06 : 0.95)
                } animation: { _ in
                    .easeInOut(duration: 0.58)
                }

            Spacer()
        }
    }
}
