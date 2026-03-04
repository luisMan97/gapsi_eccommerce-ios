//
//  gapsi_ecommerce_iosApp.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 4/03/26.
//

import SwiftUI
import SwiftData

@main
struct gapsi_ecommerce_iosApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
