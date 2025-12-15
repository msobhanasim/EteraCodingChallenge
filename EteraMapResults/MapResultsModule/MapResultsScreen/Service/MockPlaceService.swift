//
//  MockPlaceService.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import Foundation
import CoreLocation

final class MockPlaceService: PlaceService {
    
    func fetchPlaces() async throws -> [Place] {
        // Simulate network latency
        try await Task.sleep(nanoseconds: 450_000_000)
        
        return (0..<3).map { _ in
            fetchPlace()
        }
    }
    
    func fetchPlace() -> Place {
        // Placeholder images
        let urls: [URL] = [
            URL(string: "https://picsum.photos/500/350?random=1")!,
            URL(string: "https://picsum.photos/500/350?random=2")!,
            URL(string: "https://picsum.photos/500/350?random=3")!
        ]
        
        return Place(
            name: ["Entrecôte Café de Paris - The Dubai Mall",
                   "Akira Back Dubai",
                   "L'Azure Restaurant",
                   "Slate Kitchen & Cafe’",
                   "Sangohan restaurant"]
                .randomElement() ?? "Sangohan restaurant",
            rating: Double.random(in: 4.0...4.9),
            category: ["Indian", "Italian", "Cafe", "Steakhouse"].randomElement() ?? "Cafe",
            area: ["Jumeirah", "Downtown", "Marina", "Business Bay"].randomElement() ?? "Marina",
            isOpenNow: Bool.random(),
            closesAt: "3AM",
            distanceMeters: Int.random(in: 80...2500),
            latestReview: "The food and the ambience was amazing",
            photoURLs: urls
        )
    }
}
