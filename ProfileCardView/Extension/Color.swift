//
//  Color.swift
//  ProfileCardView
//
//  Created by Pankaj Rana on 16/07/26.
//
import SwiftUI

// MARK: - Color Tokens

extension Color {
    static let cardBG = Color(red: 0.07, green: 0.07, blue: 0.08)      // near-black card (collapsed sheet)
    static let cardBGSecondary = Color(red: 0.11, green: 0.11, blue: 0.12)
    static let pillBG = Color.black.opacity(0.32)                      // dark frosted pill, sits on top of photo
    static let dimText = Color.white.opacity(0.68)
    static let hairline = Color.white.opacity(0.16)

    /// The signature multicolor "Follow" gradient — teal → sage → amber → coral → pink → lilac.
    static let followGradient = LinearGradient(
        stops: [
            .init(color: Color(red: 0.42, green: 0.78, blue: 0.88), location: 0.00),
            .init(color: Color(red: 0.68, green: 0.78, blue: 0.68), location: 0.10),
            .init(color: Color(red: 1.00, green: 0.72, blue: 0.35), location: 0.35),
            .init(color: Color(red: 1.00, green: 0.58, blue: 0.35), location: 0.50),
            .init(color: Color(red: 0.98, green: 0.42, blue: 0.50), location: 0.72),
            .init(color: Color(red: 0.72, green: 0.65, blue: 0.82), location: 1.00)
        ],
        startPoint: .leading,
        endPoint: .trailing
    )

    /// Small sparkle badge gradient (the star icon chip)
    static let sparkleGradient = LinearGradient(
        colors: [
            Color(red: 1.00, green: 0.65, blue: 0.30), // Orange
            Color(red: 1.00, green: 0.45, blue: 0.45), // Coral
            Color(red: 0.95, green: 0.35, blue: 0.55)  // Pink
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
