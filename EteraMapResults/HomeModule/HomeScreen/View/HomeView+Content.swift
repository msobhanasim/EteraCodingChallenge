//
//  HomeView+Content.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

extension HomeView {
    var content: some View {
        ZStack {
            Color(.darkBackground).ignoresSafeArea()
            
            Button {
                router.openMapResults(forQuery: viewModel.getSearchQuery(
                        query: "Restaurants"
                    )
                )
            } label: {
                Text("Open Map Results")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.white)
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
