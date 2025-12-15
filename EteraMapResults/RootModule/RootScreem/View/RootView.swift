//
//  RootView.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

struct RootView: View {
    
    @StateObject var viewModel = RootViewModel()
    
    @StateObject var router = AppRouter()
    
    @StateObject var appState = AppStates()
    
    var body: some View {
        if appState.isLoggedIn {
            HomeView()
                .environmentObject(router)
            
        } else {
            Text("Login Flow...")
        }
    }
}

#Preview {
    RootView()
}
