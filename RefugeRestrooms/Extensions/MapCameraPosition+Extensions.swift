//
//  MapCameraPosition+Extensions.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation
import _MapKit_SwiftUI

extension MapCameraPosition {
    static var apple: MapCameraPosition {
        .region(MKCoordinateRegion(center: .init(latitude: 47.2692, longitude: 11.4041), span: .init(latitudeDelta: 0.01, longitudeDelta: 0.01)))
    }
}
