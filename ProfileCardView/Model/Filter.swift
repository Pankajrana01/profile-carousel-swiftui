//
//  Filter.swift
//  ProfileCardView
//
//  Created by Pankaj Rana on 16/07/26.
//

import SwiftUI

// MARK: - Filters
 
enum SortOption: String, CaseIterable, Identifiable {
    case name = "Name"
    case followers = "Followers"
    case creations = "Creations"
    case recentlyAdded = "Recently Added"

    var id: Self { self }
}
 
struct FilterOptions {
    var sortOption: SortOption = .name
    var verifiedOnly: Bool = false
    var hasCreations: Bool = false
}
