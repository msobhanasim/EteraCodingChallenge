//
//  MapResultsView+Content.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI
import MapKit

extension MapResultsView {
    var mapView: some View {
        Map(coordinateRegion: $viewModel.mapRegion)
            .ignoresSafeArea()
    }
    
    var topSearchNFilterBar: some View {
        VStack(spacing: 10) {
            SearchHeaderView(query: viewModel.query) {
                dismiss()
            }
            .padding(.horizontal, 16)
            
            FilterChipsView()
        }
        .padding(.bottom)
    }
    
    var scrollableSheetMainContent: some View {
//        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack {
                ForEach(viewModel.places) { place in
                    ResultCardView(place: place)
                    
                }
            }
//        }
        
    }
    
    @ViewBuilder
    var scrollableSheetHeaderContent: some View {
        HStack {
            if viewModel.selectedDetent == .relative(0.125) {
                Spacer()
                
            }
            
            Text("Over 300 restaurants")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(.labelSecondary)
            
            Spacer()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, viewModel.selectedDetent == .relativeTop(1) ? 0 : 14)
        .padding(.bottom, viewModel.selectedDetent == .relativeTop(1) ? 10 : 0)
        .padding(.bottom, viewModel.selectedDetent == .relative(0.125) ? 10 : 0)
        
    }
}
