//
//  Place.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import Foundation
import CoreLocation

struct Place: Identifiable {
    let id: UUID
    let name: String
    let rating: Double
    let category: String
    let area: String
    let isOpenNow: Bool
    let closesAt: String
    let distanceMeters: Int
    let latestReview: String
    let photoURLs: [URL]
    
    init(
        id: UUID = UUID(),
        name: String,
        rating: Double,
        category: String,
        area: String,
        isOpenNow: Bool,
        closesAt: String,
        distanceMeters: Int,
        latestReview: String,
        photoURLs: [URL],
    ) {
        self.id = id
        self.name = name
        self.rating = rating
        self.category = category
        self.area = area
        self.isOpenNow = isOpenNow
        self.closesAt = closesAt
        self.distanceMeters = distanceMeters
        self.latestReview = latestReview
        self.photoURLs = photoURLs
    }
}


