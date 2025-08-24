//
//  ContentView.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import MapKit
import SwiftUI

struct ContentView: View {
    @Environment(\.httpClient) private var httpClient
    @State private var locationManager = LocationManager.shared
    @State private var restrooms: [RestRoomModel] = []
    @State private var selectedRestroom: RestRoomModel?
    @State private var visibleRegion: MKCoordinateRegion?
    @State private var postion: MapCameraPosition = .userLocation(
        fallback: .automatic
    )

    var body: some View {
        ZStack {

            Map(position: $postion) {
                ForEach(restrooms) { restroom in
                    Annotation(restroom.name, coordinate: restroom.coordinate) {
                        Text("🚻")
                            .scaleEffect(selectedRestroom == restroom ? 1.8 : 1)
                            .font(.title)
                            .onTapGesture {
                                withAnimation {
                                    selectedRestroom = restroom
                                }
                            }.animation(
                                .spring(duration: 0.28),
                                value: selectedRestroom
                            )
                    }
                }
            }

        }.task(id: locationManager.region) {
            visibleRegion = locationManager.region
            
            await loadRestrooms()
        }
        .onMapCameraChange { context in
            visibleRegion = context.region
        }
        .sheet(item: $selectedRestroom, content: { restroom in
            RestroomDetailView(restroom: restroom).presentationDetents([.fraction(0.33)])
        })
        .overlay(alignment: .topLeading) {
            Button(
                action: {
                    Task {
                        await loadRestrooms()
                    }
                },
                label: {
                    Image(systemName: "arrow.clockwise.circle.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.white, .blue)
                }
            )
        }

    }

    private func loadRestrooms() async {

        let coordinate = visibleRegion?.center ?? locationManager.region.center

        do {
            print("lat \(coordinate.latitude)")
            print("lon \(coordinate.longitude)")
            restrooms = try await httpClient.fetchRestrooms(
                url: Constants.Urls.restroomsByLocation(
                    latitude: coordinate.latitude,
                    longitude: coordinate.longitude
                )
            )
        } catch {
            print(error.localizedDescription)
        }

    }
}

#Preview {
    ContentView().environment(\.httpClient, MockRestroomClient())
}
