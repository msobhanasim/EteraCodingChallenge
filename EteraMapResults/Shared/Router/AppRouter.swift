//
//  AppRouter.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

internal import Combine
import SwiftUI

final class AppRouter: ObservableObject {
    @Published var path = NavigationPath()
    
    func openMapResults(forQuery query: SearchQuery) {
        path.append(query)
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
