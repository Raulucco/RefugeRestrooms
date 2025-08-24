//
//  RefugeRestroomsApp.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import SwiftUI

@main
struct RefugeRestroomsApp: App {
    
    var body: some Scene {
        WindowGroup {
            ContentView().environment(\.httpClient, RestRoomClient())
        }
    }
}
