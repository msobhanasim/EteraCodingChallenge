//
//  SearchHeaderView+Content.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

extension SearchHeaderView {
    var backButton: some View {
        Button(action: { didTapDismiss?() }) {
            Image(systemName: "chevron.left")
                .font(.system(size: 16, weight: .semibold))
                .frame(width: 44, height: 44)
                .background(Color.white.opacity(0.08))
                .clipShape(Circle())
                .foregroundStyle(.labelPrimary)
        }
    }
    
    var searchBar: some View {
        HStack(spacing: 10) {
            Image(.searchIc)
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 2) {
                Text(query.query)
                    .font(.system(size: 14, weight: .semibold))
                
                Text(query.location)
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
            }

        }
        .padding(.horizontal, 12)
        .frame(height: 44)
        .padding(.leading, 5)
        .padding(.trailing, 22)
        .background {
            ZStack {
                Color(.darkBackground)
                
                Color.white.opacity(0.08)
            }
        }
        .clipShape(Capsule())
        .shadow(radius: 3)
        .padding(2)
        .background {
            Color.fillPrimary
                .clipShape(Capsule())
                .offset(y: 1)
        }
    }
}
