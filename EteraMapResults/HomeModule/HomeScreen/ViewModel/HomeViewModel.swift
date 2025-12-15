//
//  HomeViewModel.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//


final class HomeViewModel {
    private let locationProvider: LocationProviding

    init(locationProvider: LocationProviding) {
        self.locationProvider = locationProvider
    }

    func getSearchQuery(query: String) -> SearchQuery {
        SearchQuery(
            query: query,
            location: locationProvider.getLocationAsString()
        )
    }
    
}
