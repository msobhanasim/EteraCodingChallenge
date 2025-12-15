//
//  AppStates.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

internal import Combine
import SwiftUI

final class AppStates: ObservableObject {
    ///
    /// This implementation is just to replicate the real world project.
    ///
    
     @AppStorage("isUserLoggedIn") var isLoggedIn: Bool = true

}
