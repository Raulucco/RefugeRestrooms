//
//  ActionButtons.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//


import SwiftUI
import MapKit

struct ActionButtons: View {
    
    let mapItem: MKMapItem
    
    var body: some View {
        HStack {
            
            Button(action: {
                MKMapItem.openMaps(with: [mapItem])
            }, label: {
                HStack {
                    HStack {
                        Image(systemName: "car.circle.fill")
                        Text("Take me there")
                    }
                }
            }).buttonStyle(.bordered)
                .tint(.green)
            
            Spacer()
            
        }
    }
}
