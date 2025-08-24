//
//  HttpClient.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation

protocol HttpClient {
    func fetchRestrooms(url: URL) async throws -> [RestRoomModel]
}
