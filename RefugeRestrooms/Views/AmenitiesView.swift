//
//  AmenitiesView.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import SwiftUI

struct AmenitiesView: View {
    let restroom: RestRoomModel
    var body: some View {
        HStack(spacing: 12) {
            AmenityView(symbol: "♿️", isEnable: restroom.accessible)
            AmenityView(symbol: "👫", isEnable: restroom.unisex)
            AmenityView(symbol: "🚼", isEnable: restroom.changingTable)
        }
    }
}

struct AmenityView: View {
    let symbol: String
    let isEnable: Bool
    
    var body: some View {
        if isEnable {
            Image(systemName: symbol)
        }
    }
}

#Preview {
    let restrooms: [RestRoomModel] = PreviewData.load(file: "restrooms")
    AmenitiesView(restroom: restrooms.first!)
}
