//
//  FilterChipsView.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

struct FilterChipsView: View {
    @State var selectedFilter: FilterChips?
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(getFilterChips(), id: \.id) { filter in
                    Button {
                        selectedFilter = filter
                    } label: {
                        HStack(spacing: 6) {
                            if let validIconName = filter.icon {
                                Image(validIconName)
                                    .frame(width: 20, height: 20)
                            }
                            
                            if let validName = filter.name {
                                Text(validName)
                                    .font(.system(size: 13, weight: .semibold))
                                    .tint(.white)
                            }
                            
                            if filter.isExpandable {
                                Image(systemName: "chevron.down")
                                    .font(.system(size: 11, weight: .semibold))
                                    .opacity(0.8)
                                    .tint(.white)
                                
                            }
                        }
                        .padding(.horizontal, 12)
                        .frame(height: 34)
                        .background(selectedFilter?.id == filter.id ? Color(.fillPrimary) : Color.white.opacity(0.1))
                        .clipShape(Capsule())
                        
                    }
                }
            }
            .padding(.horizontal, 16)
        }
    }
    
}

#Preview {
    ZStack {
        Color(.darkBackground)
        
        FilterChipsView()
            
    }
    .preferredColorScheme(.dark)
    
    
}
