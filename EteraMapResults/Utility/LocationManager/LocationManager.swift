//
//  LocationManager.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import Foundation

final class LocationManager: LocationProviding {
    
    private init() {}
    
    static let shared = LocationManager()
    
    func getLocationAsString() -> String {
        "Dubai - United Arab Emirates"
    }
}
