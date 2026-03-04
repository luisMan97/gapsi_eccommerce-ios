//
//  Product.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

struct Product: Identifiable {
    let id: String
    let name: String
    let price: Double?
    let imageURL: URL?
}
