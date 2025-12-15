//
//  ResultCardView+Content.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

extension ResultCardView {
    var restaurantNameView: some View {
        Text(place.name)
            .font(.system(size: 22, weight: .medium))
            .foregroundStyle(.labelPrimary)
            .padding(.horizontal, 14)
    }
    
    var restaurantRatingAndTypeInfoView: some View {
        HStack(spacing: 8) {
            HStack(spacing: 5) {
                Text(String(format: "%.2f", place.rating))
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(.labelSecondary)
                
                Image(.starsIc)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 13)
            }
            
            Text("|")
            
            Text(place.category)
            
            Text("|")
            
            Text(place.area)
        }
        .foregroundStyle(.labelSecondary)
        .font(.system(size: 15, weight: .regular))
        .padding(.horizontal, 14)
    }
    
    var restaurantLocationInfoView: some View {
        HStack(spacing: 8) {
            HStack(spacing: 5) {
                Circle()
                    .fill(place.isOpenNow ? .green : .red)
                    .frame(width: 8, height: 8)
                
                Text(place.isOpenNow ? "Open now" : "Closed")
            }
            
            Text("|")
            
            Text("Close \(place.closesAt)")
            
            Text("|")
            
            Text(place.distanceMeters.formattedDistance())
            
        }
        .foregroundStyle(.labelSecondary)
        .font(.system(size: 14, weight: .regular))
        .padding(.horizontal, 14)
    }
    
    var restaurantLatestReviewView: some View {
        HStack(spacing: 5) {
            Image(.reviewerIc)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 16)
            
            Text("\"\(place.latestReview)\"")
                .font(.system(size: 13))
                .foregroundStyle(.labelSecondary)
            Spacer()
        }
        .padding(.horizontal, 14)
    }
    
    var actionView: some View {
        HStack(spacing: 10) {
            Button(action: {}) {
                HStack {
                    Image(.booknowIc)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16)
                    
                    Text("Book now")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundStyle(.white)
                        
                }
                .padding(.horizontal, 12)
                .frame(height: 34)
                .background(.white.opacity(0.1))
                .clipShape(Capsule())
                    
            }
            
            Button(action: {}) {
                HStack {
                    Image(.menuBtnIc)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16)
                    
                    Text("Menu")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundStyle(.white)
                        
                }
                .padding(.horizontal, 12)
                .frame(height: 34)
                .background(.white.opacity(0.1))
                .clipShape(Capsule())
                
            }
            
            Spacer()
        }
        .padding(.horizontal, 14)
    }
}
