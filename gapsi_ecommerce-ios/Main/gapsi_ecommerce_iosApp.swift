//
//  gapsi_ecommerce_iosApp.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 4/03/26.
//

import SwiftUI

@main
struct gapsi_ecommerce_iosApp: App {
    var body: some Scene {
        WindowGroup {
            ProductSearchFactory.getProductSearchView()
        }
    }
}
