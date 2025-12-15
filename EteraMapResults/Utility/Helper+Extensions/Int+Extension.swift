//
//  Int+Extension.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import Foundation

extension Int {

    /// Interprets `self` as distance in meters and returns a formatted string.
    ///
    /// Examples:
    /// - 850    -> "850 m"
    /// - 1_200  -> "1.2 km"
    /// - 5_000  -> "5.0 km"
    func formattedDistance() -> String {
        guard self >= 1000 else {
            return "\(self) m"
        }

        let kilometers = Double(self) / 1000.0
        return String(format: "%.1f km", kilometers)
    }
}
