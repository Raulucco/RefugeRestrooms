//
//  Constants.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation


struct Constants {
    struct Urls {
        static func restroomsByLocation(latitude: Double, longitude: Double) -> URL {
            return URL(string: "https://api.refugerestrooms.org/v1/restrooms/by_location?lat=\(latitude)&lon=\(longitude)")!
        }
    }
}
