//
//  HomeView.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var router: AppRouter
    
    var viewModel = HomeViewModel(locationProvider: LocationManager.shared)
    
    var body: some View {
        NavigationStack(path: $router.path) {
            content
                .navigationTitle("Home")
                .navigationBarTitleDisplayMode(.inline)
                .navigationDestination(for: SearchQuery.self) { query in
                    MapResultsView(query: query)
                    
                }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AppRouter())
        .preferredColorScheme(.dark)
}
