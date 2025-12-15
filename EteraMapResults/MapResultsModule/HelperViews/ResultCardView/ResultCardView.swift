//
//  ResultCardView.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

struct ResultCardView: View {
    
    let place: Place
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            restaurantNameView
            
            restaurantRatingAndTypeInfoView
            
            restaurantLocationInfoView
            
            PhotoCarouselView(urls: place.photoURLs)
            
            restaurantLatestReviewView
            
            actionView
            
            Capsule().frame(height: 0.5)
                .foregroundStyle(.labelSecondary)
                .padding(.leading, 14)
                .padding(.trailing, 8)
                .padding(.vertical)
        }
        .padding(.top, 14)
    }
}

#Preview {
    ZStack {
        Color(.bottomUpSheetBackground)
        
        ResultCardView(place: MockPlaceService().fetchPlace())
    }
    .preferredColorScheme(.dark)
}
