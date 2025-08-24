//
//  RestRoomClient.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation

struct RestRoomClient: HttpClient {

    
    private enum RestRoomClientError: Error {
        case invalidResponse
        case networkError(Error)
    }
    
    func fetchRestrooms(url: URL) async throws -> [RestRoomModel] {
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RestRoomClientError.invalidResponse
        }
        
        if httpResponse.statusCode != 200 {
            throw RestRoomClientError.invalidResponse
        }
        
        
        do {
            return try JSONDecoder().decode([RestRoomModel].self, from: data)

        } catch {
            throw RestRoomClientError.networkError(error)
        }
        
    }
}
