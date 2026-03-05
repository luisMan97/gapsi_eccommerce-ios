//
//  gapsi_ecommerce_iosApp.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 4/03/26.
//

import SwiftData
import SwiftUI

@main
struct gapsi_ecommerce_iosApp: App {
    private let modelContainer: ModelContainer

    init() {
        do {
            modelContainer = try ModelContainer(for: SearchTermModel.self)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ProductSearchFactory.getProductSearchView(modelContainer: modelContainer)
        }
        .modelContainer(modelContainer)
    }
}
