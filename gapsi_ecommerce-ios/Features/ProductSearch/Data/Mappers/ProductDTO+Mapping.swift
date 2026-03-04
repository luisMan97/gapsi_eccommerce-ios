//
//  ProductDTO+Mapping.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

extension ProductDTO {
    var toDomainModel: Product? {
        guard let usItemId, let name else { return nil }
        return Product(
            id: usItemId,
            name: name,
            price: price,
            imageURL: image.flatMap { URL(string: $0) }
        )
    }
}
