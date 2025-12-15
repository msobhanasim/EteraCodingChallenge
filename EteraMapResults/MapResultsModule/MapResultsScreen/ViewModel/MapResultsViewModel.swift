//
//  MapResultsViewModel.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

internal import Combine
import MapKit

final class MapResultsViewModel: ObservableObject {

    @Published private(set) var places: [Place] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var query: SearchQuery
    
    @Published var mapRegion: MKCoordinateRegion
    
    @Published var selectedDetent: BottomSheetPosition = .relative(0.55)
    
    private let placeService: PlaceService
    
    init(
        placeService: PlaceService = MockPlaceService(),
        query: SearchQuery
    ) {
        self.mapRegion = MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: 25.2048,
                longitude: 55.2708
            ),
            span: MKCoordinateSpan(
                latitudeDelta: 0.05,
                longitudeDelta: 0.05
            )
        )
        
        self.placeService = placeService
        
        self.query = query
        
    }

    @MainActor
    func initialLoadIfNeeded() async {
        guard places.isEmpty, !isLoading else { return }
        
        isLoading = true
        
        defer {
            isLoading = false
        }
        
        do {
            places = try await placeService.fetchPlaces()
        } catch { return }
    }
}
