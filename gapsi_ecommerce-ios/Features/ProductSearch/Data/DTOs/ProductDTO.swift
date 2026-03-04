//
//  ProductDTO.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

struct ProductDTO: Decodable {
    let usItemId: String?
    let name: String?
    let price: Double?
    let image: String?
}
