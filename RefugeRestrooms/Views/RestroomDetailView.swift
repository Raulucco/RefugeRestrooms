//
//  RestroomDetailView.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import SwiftUI

struct RestroomDetailView: View {
    let restroom: RestRoomModel
    var body: some View {
        
        VStack(alignment: .leading) {
            Text(restroom.name).font(.title3)
            
            Text(restroom.addrees)
            
            if let comment = restroom.comments?.first {
                Text(comment.description).font(.caption)
            }
            
            AmenitiesView(restroom: restroom)
            
            ActionButtons(mapItem: restroom.mapItem)

        }.padding()
        
    }
}

#Preview {
    let restrooms: [RestRoomModel] = PreviewData.load(file: "restrooms")
    RestroomDetailView(restroom: restrooms.first!)
}
