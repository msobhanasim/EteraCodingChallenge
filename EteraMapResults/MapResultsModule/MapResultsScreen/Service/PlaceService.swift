//
//  PlaceService.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import Foundation

protocol PlaceService {
    func fetchPlaces() async throws -> [Place]
}
