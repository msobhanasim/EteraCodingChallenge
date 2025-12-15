//
//  SearchHeaderView.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

struct SearchHeaderView: View {
    typealias DidTapReturn = () -> Void
    
    let query: SearchQuery
    
    let didTapDismiss: DidTapReturn?
    
    var body: some View {
        HStack(spacing: 12) {
            backButton
            
            searchBar

            Spacer()
        }
    }
}


#Preview {
    ZStack {
        Color(.darkBackground)
        
        SearchHeaderView(query: .init(query: "Restaurants", location: "Dubai - United Arab Emirates"), didTapDismiss: nil)
    }.preferredColorScheme(.dark)
        
}
