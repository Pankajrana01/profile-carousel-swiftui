//
//  Profile.swift
//  ProfileCardView
//
//  Created by Pankaj Rana on 16/07/26.
//

import SwiftUI

// MARK: - Profile Model

struct Profile: Identifiable {
    let id = UUID()
    let name: String
    let handle: String
    let bio: String
    let followers: String
    let following: String
    let creations: String
    let tags: [String]
    let imageName: String            
    let testimonialText: String
    let testimonialAuthor: String
    let testimonialHandle: String
}
