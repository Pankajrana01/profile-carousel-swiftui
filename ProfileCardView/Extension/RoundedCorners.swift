//
//  Corner.swift
//  ProfileCardView
//
//  Created by Pankaj Rana on 16/07/26.
//

import SwiftUI

// MARK: - Rounded-corner helper (top corners only, for the sheet look)

struct RoundedCorner: Shape {
    var radius: CGFloat = 32
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
