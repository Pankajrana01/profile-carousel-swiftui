//
//  ProfileCarouselView.swift
//  CasinoApp (Profile Screen — multi-profile swipe edition)
//
//  Builds on the original ProfileCardView but now supports an array of
//  profiles you can swipe (left/right) to browse, Tinder/Hinge-style:
//  the current card sits on top, the next card peeks behind it, and a
//  drag gesture rotates + slides the top card away while the next one
//  scales up into place. Tap "See profile" (or swipe up) to expand a
//  card in place as a frosted-glass sheet over the blurred hero photo —
//  it does NOT cover the whole screen, matching the reference: the top
//  bar + a strip of the photo stay visible above it. Swipe down (or tap
//  the reset icon) to collapse it again. All info in the expanded sheet
//  is shown at once (no ScrollView).
//
//  Drop this file into any SwiftUI project (iOS 16+) and set
//  ProfileCarouselView() as your root view to preview it.
//

//
//  ProfileCarouselView.swift
//  ProfileCardView
//
//  Created by Pankaj Rana on 14/07/26.
//

import SwiftUI

// MARK: - Root View

struct ProfileCarouselView: View {
    private let profiles: [Profile] = sampleProfiles
    private let expandedTopInset: CGFloat = 130
    private let cardSpring = Animation.spring(response: 0.5, dampingFraction: 0.85)

    @State private var currentIndex = 0
    @State private var dragOffset: CGFloat = 0
    @State private var verticalDragOffset: CGFloat = 0
    @State private var isExpanded = false
    @State private var appearTags = false
    @State private var shimmer = false
    @State private var carouselIndex = 0
    @State private var showFilters = false
    @State private var filters = FilterOptions()


    var body: some View {
        GeometryReader { geo in
            ZStack {
                heroBackground

                VStack(spacing: 0) {
                    topBar
                    if !isExpanded {
                        pageIndicator
                            .padding(.top, 10)
                    }
                    Spacer(minLength: 0)
                }
                .padding(.top, 8)

                VStack {
                    Spacer(minLength: 0)
                    cardStack(totalHeight: geo.size.height)
                }
                .ignoresSafeArea(edges: isExpanded ? .bottom : [])
            }
        }
        .background(Color.black)
        .onAppear {
            withAnimation(.easeOut(duration: 0.6).delay(0.2)) { appearTags = true }
            withAnimation(.linear(duration: 3).repeatForever(autoreverses: true)) {
                shimmer.toggle()
            }
        }
    }

    // MARK: Hero background — real bg1...bg5 assets, crossfading with the current profile

    private var heroBackground: some View {
        GeometryReader { geo in
            ZStack {
                ForEach(Array(profiles.enumerated()), id: \.element.id) { index, profile in
                    Image(profile.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .clipped()
                        .offset(x: parallaxOffset(for: index, width: geo.size.width))
                        .opacity(heroOpacity(for: index))
                        .animation(.easeInOut(duration: 0.35), value: currentIndex)
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .overlay(
            LinearGradient(
                colors: [.clear, .black.opacity(isExpanded ? 0.45 : 0.6)],
                startPoint: .center, endPoint: .bottom
            )
        )
        .blur(radius: isExpanded ? 24 : 0)
        .scaleEffect(isExpanded ? 1.1 : 1.0)
        .animation(.spring(response: 0.6, dampingFraction: 0.85), value: isExpanded)
        .ignoresSafeArea()
    }

    private func heroOpacity(for index: Int) -> Double {
        let relative = index - currentIndex
        if relative == 0 { return 1 }
        let dragFraction = min(abs(dragOffset) / 160, 1)
        if (relative == 1 && dragOffset < 0) || (relative == -1 && dragOffset > 0) {
            return dragFraction * 0.85
        }
        return 0
    }

    private func parallaxOffset(for index: Int, width: CGFloat) -> CGFloat {
        let relative = index - currentIndex
        guard relative == 0, !isExpanded else { return 0 }
        return dragOffset * 0.08
    }

    // MARK: Top bar

    private var topBar: some View {
        HStack {
            Button {
                withAnimation(cardSpring) { isExpanded = false }
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background(Circle().fill(.black.opacity(0.35)))
            }
            
            Spacer()
            
            if isExpanded {
                Text(profiles[currentIndex].handle)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(.white)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
            
            Spacer()
            
            Button {
                showFilters = true
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 12, weight: .semibold))
                    Text("Filter")
                        .font(.system(size: 12, weight: .semibold))
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Capsule().fill(Color.black.opacity(0.35)))
            }
        }
        .padding(.horizontal, 20)
        .animation(.easeInOut(duration: 0.3), value: isExpanded)
        .sheet(isPresented: $showFilters) {
            FilterView(filters: $filters)
        }
    }

    // MARK: Page dots

    private var pageIndicator: some View {
        HStack(spacing: 6) {
            ForEach(profiles.indices, id: \.self) { i in
                Capsule()
                    .fill(.white.opacity(i == currentIndex ? 0.9 : 0.3))
                    .frame(width: i == currentIndex ? 18 : 6, height: 6)
                    .animation(.spring(response: 0.4, dampingFraction: 0.8), value: currentIndex)
            }
        }
    }

    // MARK: - Card stack (the swipeable part)
    //
    // A single unified drag gesture handles BOTH directions:
    //   - mostly-horizontal drag  -> switch to the next/previous profile
    //     (only while collapsed, so it doesn't fight the expanded sheet)
    //   - mostly-vertical drag    -> swipe up to expand, swipe down to
    //     collapse the current profile's full view, à la a bottom sheet.

    private func cardStack(totalHeight: CGFloat) -> some View {
        ZStack {
            ForEach(Array(profiles.enumerated()), id: \.element.id) { index, profile in
                let relative = index - currentIndex
                // While a card is expanded, only the front card renders —
                // peek cards used to keep their frame at full height too
                // and bled through behind the glass panel.
                if abs(relative) <= 1, !isExpanded || relative == 0 {
                    cardView(for: profile, relative: relative, totalHeight: totalHeight)
                        .zIndex(relative == 0 ? 10 : Double(-abs(relative)))
                }
            }
        }
        .gesture(
            DragGesture(minimumDistance: 12)
                .onChanged { value in
                    let dx = value.translation.width
                    let dy = value.translation.height
                    if abs(dx) > abs(dy) {
                        if !isExpanded { dragOffset = dx }
                    } else {
                        verticalDragOffset = dy
                    }
                }
                .onEnded { value in
                    let dx = value.translation.width
                    let dy = value.translation.height
                    if abs(dx) > abs(dy) {
                        if !isExpanded {
                            let threshold: CGFloat = 110
                            var newIndex = currentIndex
                            if dx < -threshold, currentIndex < profiles.count - 1 {
                                newIndex += 1
                            } else if dx > threshold, currentIndex > 0 {
                                newIndex -= 1
                            }
                            withAnimation(cardSpring) {
                                currentIndex = newIndex
                                dragOffset = 0
                            }
                        }
                    } else {
                        let threshold: CGFloat = 70
                        if isExpanded, dy > threshold {
                            withAnimation(cardSpring) { isExpanded = false }
                        } else if !isExpanded, dy < -threshold {
                            withAnimation(cardSpring) { isExpanded = true }
                        }
                        withAnimation(cardSpring) { verticalDragOffset = 0 }
                    }
                }
        )
    }

    /// Renders one card at a given position relative to the current index.
    /// relative == 0  -> the active, front-most, fully detailed card
    /// relative == ±1 -> a scaled/rotated "peek" of the neighboring profile
    @ViewBuilder
    private func cardView(for profile: Profile, relative: Int, totalHeight: CGFloat) -> some View {
        let isFront = relative == 0
        let dragProgress = isFront ? dragOffset : dragOffset * 0.15
        let rotation = isFront
            ? Double(dragOffset / 22)
            : Double(relative) * 5
        let scale = isFront ? 1.0 : 0.93
        let xOffset = CGFloat(relative) * 26 + dragProgress

        let verticalRubberBand: CGFloat = isFront
            ? max(-40, min(40, verticalDragOffset)) * 0.35
            : 0

        let yOffset: CGFloat = (isFront ? 0 : 14) + verticalRubberBand

        let opacity = abs(relative) > 1
            ? 0
            : (isFront ? 1 : 0.55)

        let cardHeight: CGFloat = (isExpanded && isFront)
            ? max(totalHeight - expandedTopInset, 320)
            : 360

        cardContent(for: profile, isFront: isFront)
            .frame(height: cardHeight)
            .background(cardBackground(isFront: isFront))
            .clipShape(cardClipShape(isFront: isFront))
            .overlay(
                cardClipShape(isFront: isFront)
                    .stroke(
                        .white.opacity(isFront ? 0.10 : 0.05),
                        lineWidth: 1
                    )
            )
            .shadow(
                color: .black.opacity(0.45),
                radius: 28,
                x: 0,
                y: -8
            )
            .padding(.horizontal, isExpanded ? 0 : 16)
            .scaleEffect(scale)
            .rotationEffect(.degrees(rotation), anchor: .bottom)
            .offset(x: xOffset, y: yOffset)
            .opacity(opacity)
            .allowsHitTesting(isFront)
            .animation(cardSpring, value: currentIndex)
            .animation(cardSpring, value: isExpanded)
    }

    private func cardClipShape(isFront: Bool) -> RoundedCorner {
        if isExpanded && isFront {
            // sheet look: only the top corners are rounded
            return RoundedCorner(radius: 32, corners: [.topLeft, .topRight])
        }
        return RoundedCorner(radius: 32, corners: .allCorners)
    }

    /// Collapsed cards use the solid near-black sheet look; expanded cards
    /// become a translucent "glass" panel so the blurred hero photo shows
    /// through — matching the reference screenshot — with a soft dark
    /// vignette layered in near the top-left so the name stays legible.
    @ViewBuilder
    private func cardBackground(isFront: Bool) -> some View {
        if isExpanded && isFront {
            // No .material here on purpose — the hero image is already
            // blurred/scaled behind this card (see heroBackground), so we
            // just let it show straight through with a light dark tint +
            // vignette for text contrast, instead of an extra frosted layer
            // that was washing everything out grey.
            ZStack {
                Color.black.opacity(0.16)
                RadialGradient(
                    colors: [.black.opacity(0.5), .clear],
                    center: .topLeading, startRadius: 10, endRadius: 420
                )
                LinearGradient(
                    colors: [.clear, .black.opacity(0.4)],
                    startPoint: .center, endPoint: .bottom
                )
            }
        } else {
            Color.cardBG
        }
    }

    // MARK: Card content

    @ViewBuilder
    private func cardContent(for profile: Profile, isFront: Bool) -> some View {
        VStack(spacing: 0) {
            Capsule()
                .fill(.white.opacity(0.35))
                .frame(width: 44, height: 5)
                .padding(.top, 10)
                .padding(.bottom, isExpanded && isFront ? 6 : 0)
                .contentShape(Rectangle().inset(by: -12)) // bigger, easier drag target
            VStack(alignment: .leading, spacing: (isExpanded && isFront) ? 13 : 18) {

                // Name + See profile / collapse row
                HStack(alignment: .top) {
                    Text(profile.name)
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.white)
                        .lineSpacing(0)
                        .fixedSize(horizontal: false, vertical: true)

                    Spacer()

                    if isExpanded && isFront {
                        Button {
                            withAnimation(cardSpring) { isExpanded = false }
                        } label: {
                            Image(systemName: "arrow.uturn.backward")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(width: 34, height: 34)
                                .background(Circle().fill(.white.opacity(0.14)))
                        }
                        .transition(.opacity.combined(with: .scale))
                    } else if isFront {
                        Button {
                            withAnimation(cardSpring) { isExpanded = true }
                        } label: {
                            Text("See profile")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(Color.white)
                        }
                    }
                }
                .padding(.top, 4)

                // handle + star + mail
                HStack(spacing: 10) {
                    Text(profile.handle)
                        .font(.system(size: 14))
                        .foregroundStyle(Color.dimText)

                    Spacer()

                    if isFront {
                        ZStack {
                            Circle()
                                .fill(Color.sparkleGradient)
                                .frame(width: 34, height: 34)
                                .blur(radius: 6)
                                .opacity(shimmer ? 0.9 : 0.6)
                            Image(systemName: "sparkle")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(.white)
                        }

                        Image(systemName: "envelope.fill")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(.black)
                            .frame(width: 34, height: 34)
                            .background(Circle().fill(Color.white))
                    }
                }

                // bio
                Text(profile.bio)
                    .font(.system(size: 14))
                    .foregroundStyle(Color.dimText)
                    .fixedSize(horizontal: false, vertical: true)

                // stats row
                HStack(spacing: 34) {
                    statItem(value: profile.followers, label: "Followers")
                    statItem(value: profile.following, label: "Following")
                    statItem(value: profile.creations, label: "Creations")
                }
                .padding(.top, 2)

                if isExpanded && isFront {
                    tagCloud(for: profile)
                    imageCarousel
                    testimonial(for: profile)
                    Spacer(minLength: 12)
                } else if isFront {
                    followButton
                        .padding(.top, 4)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, isExpanded && isFront ? 10 : 18)
        }
        // let a vertical swipe anywhere in the header area toggle
        // expand/collapse too, not just the tiny grabber capsule
        // NOTE: vertical expand/collapse swipes are handled by the single
        // unified DragGesture on cardStack (below) — no separate gesture
        // is attached here anymore, since a highPriorityGesture on this
        // content view was intercepting ALL drags that started over text
        // (including horizontal profile-swipes) before cardStack ever saw
        // them.
    }

    private func statItem(value: String, label: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.white)
            Text(label)
                .font(.system(size: 13))
                .foregroundStyle(Color.dimText)
        }
    }

    private var followButton: some View {
        Text("Follow")
            .font(.system(size: 18, weight: .semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(Capsule().fill(Color.followGradient))
            .overlay(Capsule().stroke(.white.opacity(0.25), lineWidth: 0.5))
            .scaleEffect(shimmer ? 1.0 : 0.985)
            .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: shimmer)
    }

    // MARK: Tag pills

    private func tagCloud(for profile: Profile) -> some View {
        FlowLayout(spacing: 8) {
            ForEach(Array(profile.tags.enumerated()), id: \.offset) { index, tag in
                Text(tag)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.white.opacity(0.9))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Capsule().fill(Color.pillBG))
                    .overlay(Capsule().stroke(Color.hairline, lineWidth: 1))
                    .opacity(appearTags ? 1 : 0)
                    .offset(y: appearTags ? 0 : 8)
                    .animation(
                        .easeOut(duration: 0.4).delay(Double(index) * 0.06),
                        value: appearTags
                    )
            }
        }
    }

    // MARK: Image carousel ("Creations")

    private var imageCarousel: some View {
        VStack(alignment: .leading, spacing: 12) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(0..<5) { i in
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: creationGradient(i),
                                    startPoint: .topLeading, endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 78, height: 78)
                            .overlay(
                                Image(systemName: creationIcon(i))
                                    .font(.system(size: 22))
                                    .foregroundStyle(.white.opacity(0.85))
                            )
                            .scaleEffect(carouselIndex == i ? 1.0 : 0.94)
                            .animation(.spring(response: 0.4, dampingFraction: 0.7), value: carouselIndex)
                    }
                }
            }

            HStack(spacing: 10) {
                circleButton(system: "chevron.left") {
                    withAnimation { carouselIndex = max(0, carouselIndex - 1) }
                }
                circleButton(system: "chevron.right") {
                    withAnimation { carouselIndex = min(4, carouselIndex + 1) }
                }
            }
        }
    }

    private func circleButton(system: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: system)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 32, height: 32)
                .background(Circle().fill(.white.opacity(0.14)))
        }
    }

    private func creationGradient(_ i: Int) -> [Color] {
        let palettes: [[Color]] = [
            [.orange.opacity(0.6), .brown.opacity(0.5)],
            [.green.opacity(0.5), .yellow.opacity(0.4)],
            [.red.opacity(0.5), .orange.opacity(0.5)],
            [.pink.opacity(0.4), .purple.opacity(0.4)],
            [.teal.opacity(0.4), .blue.opacity(0.4)]
        ]
        return palettes[i % palettes.count]
    }

    private func creationIcon(_ i: Int) -> String {
        ["fork.knife", "leaf", "flame", "cup.and.saucer", "fork.knife.circle"][i % 5]
    }

    // MARK: Testimonial

    private func testimonial(for profile: Profile) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(
                    LinearGradient(colors: [.orange.opacity(0.6), .pink.opacity(0.5)],
                                   startPoint: .top, endPoint: .bottom)
                )
                .frame(width: 40, height: 40)
                .overlay(Image(systemName: "person.fill").foregroundStyle(.white.opacity(0.8)))

            VStack(alignment: .leading, spacing: 8) {
                Text(profile.testimonialText)
                    .font(.system(size: 13.5))
                    .foregroundStyle(.white.opacity(0.92))
                    .fixedSize(horizontal: false, vertical: true)

                VStack(alignment: .leading, spacing: 1) {
                    Text(profile.testimonialAuthor)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.white)
                    Text(profile.testimonialHandle)
                        .font(.system(size: 12))
                        .foregroundStyle(Color.dimText)
                }
            }
        }
        .padding(.top, 4)
    }
}


// MARK: - Preview

#Preview {
    ProfileCarouselView()
        .preferredColorScheme(.dark)
}
