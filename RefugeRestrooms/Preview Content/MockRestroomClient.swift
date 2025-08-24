//
//  MockRestroomClient.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation

struct MockRestroomClient: HttpClient {
    func fetchRestrooms(url: URL) async throws -> [RestRoomModel] {
        return PreviewData.load(file: "restrooms")
    }
}
