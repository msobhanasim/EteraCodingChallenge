//
//  MapResultsView.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

struct MapResultsView: View {
    @StateObject var viewModel: MapResultsViewModel
    
    @Environment(\.dismiss) var dismiss
    
    let availableDetents: [BottomSheetPosition] = [
        .relative(0.125),
        .relative(0.55),
        .relativeTop(1)
    ]
    
    init(query: SearchQuery) {
        self._viewModel = StateObject(
            wrappedValue: MapResultsViewModel(query: query)
        )
        
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            
            Color(.darkBackground).ignoresSafeArea()
            
            VStack(spacing: .zero) {
                topSearchNFilterBar
                
                mapView.bottomSheet(
                    bottomSheetPosition: $viewModel.selectedDetent,
                    switchablePositions: availableDetents,
                    headerContent: {
                        scrollableSheetHeaderContent
                        
                    }, mainContent: {
                        scrollableSheetMainContent
                        
                    })
                .enableAppleScrollBehavior()
                .customBackground(
                    ZStack {
                        Color(.bottomUpSheetBackground)
                        
                    }
                )
                .dragIndicatorColor(.fillPrimary.opacity(viewModel.selectedDetent == .relativeTop(1) ? 0.0 : 1.0))
            }
        }
        .navigationBarBackButtonHidden()
        .task { await viewModel.initialLoadIfNeeded() }
    }
}

#Preview {
    MapResultsView(query: .init(
        query: "Restaurants",
        location: LocationManager.shared.getLocationAsString()
    ))
    .preferredColorScheme(.dark)
}
