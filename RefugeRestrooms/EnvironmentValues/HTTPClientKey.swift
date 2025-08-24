//
//  HTTPClientKey.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation
import SwiftUI

private struct HTTPClientKey: EnvironmentKey {
    static var defaultValue: HttpClient = RestRoomClient()
}

extension EnvironmentValues {
    var httpClient: HttpClient {
        get {
            self[HTTPClientKey.self]
        } set {
            self[HTTPClientKey.self] = newValue
        }
    }
}
