//
//  PreviewData.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation
struct PreviewData {
    static func load<T:Decodable>(file: String) -> T {
        guard let path = Bundle.main.path(forResource: file, ofType: "json") else {
            fatalError( "File \(file).json not found")
        }
        
        do {
            let data = try Data(contentsOf: URL(filePath: path))
            return try! JSONDecoder().decode(T.self, from: data)
        } catch {
            fatalError("Error reading file: \(error)")
        }
    }
}
