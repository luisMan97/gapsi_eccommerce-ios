//
//  ProductDTOMappingTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@Suite("ProductDTO+Mapping")
struct ProductDTOMappingTests {
    @Test
    func toDomainModel_returnsMappedProduct_whenRequiredFieldsExist() {
        let dto = ProductDTO(
            usItemId: "123",
            name: "MacBook",
            price: 1499.0,
            image: "https://example.com/mac.png"
        )

        let product = dto.toDomainModel

        #expect(product?.id == "123")
        #expect(product?.name == "MacBook")
        #expect(product?.price == 1499.0)
        #expect(product?.imageURL?.absoluteString == "https://example.com/mac.png")
    }

    @Test
    func toDomainModel_returnsNil_whenRequiredFieldsAreMissing() {
        let dtoWithoutId = ProductDTO(
            usItemId: nil,
            name: "Keyboard",
            price: 49.0,
            image: nil
        )

        let dtoWithoutName = ProductDTO(
            usItemId: "123",
            name: nil,
            price: 49.0,
            image: nil
        )

        #expect(dtoWithoutId.toDomainModel == nil)
        #expect(dtoWithoutName.toDomainModel == nil)
    }
}
