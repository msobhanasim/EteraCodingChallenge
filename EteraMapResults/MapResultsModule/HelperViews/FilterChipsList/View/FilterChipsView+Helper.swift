//
//  FilterChipsView+Helper.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import Foundation

extension FilterChipsView {
    func getFilterChips() -> [FilterChips] {
        return [
            FilterChips(id: 0, icon: "filters_ic"),
            FilterChips(id: 1, name: "Sort", icon: "sort_ic"),
            FilterChips(id: 2, icon: "map_ic"),
            FilterChips(id: 3, name: "Cuisines", isExpandable: true),
            FilterChips(id: 4, name: "Brunch", isExpandable: true),
            FilterChips(id: 5, name: "Rating 4.0+"),
            FilterChips(id: 6, name: "Distance"),
            
        ]
    }
}
