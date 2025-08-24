//
//  RestRoomModel.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation
import CoreLocation
import MapKit
import Contacts

struct RestRoomModel: Codable, Identifiable, Equatable {
    let id: Int
    let name: String
    let street: String
    let city: String
    let state: String
    let comments: String?
    let accessible: Bool
    let unisex: Bool
    let changingTable: Bool
    let latitude: Double
    let longitude: Double
    
    var addrees: String {
        return "\(street), \(city), \(state)"
    }
    
    var coordinate: CLLocationCoordinate2D {
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case street
        case city
        case state
        case comments
        case accessible
        case unisex
        case changingTable = "changing_table"
        case latitude
        case longitude
    }
}

extension RestRoomModel {
    var  mapItem: MKMapItem {
        let addressDictionary: [String: Any] = [
            CNPostalAddressStreetKey: self.street,
            CNPostalAddressCityKey: self.city,
            CNPostalAddressStateKey: self.state
        ]
        let mapItem = MKMapItem(placemark: MKPlacemark(coordinate: coordinate, addressDictionary: addressDictionary))
        mapItem.name = name
        return mapItem
    }
}
