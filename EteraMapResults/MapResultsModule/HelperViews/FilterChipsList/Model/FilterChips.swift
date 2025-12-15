//
//  FilterChips.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import Foundation

struct FilterChips: Identifiable {
    let id: Int
    let name: String?
    let icon: String?
    let isExpandable: Bool
    
    init(id: Int, name: String? = nil, icon: String? = nil, isExpandable: Bool = false) {
        self.id = id
        self.name = name
        self.icon = icon
        self.isExpandable = isExpandable
    }
    
}
