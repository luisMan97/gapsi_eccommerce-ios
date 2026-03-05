//
//  ProductDTOTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@Suite("ProductDTO")
struct ProductDTOTests {
    @MainActor
    @Test
    func decode_parsesAllFields() async throws {
        let json = """
        {
          "usItemId": "123",
          "name": "iPhone",
          "price": 999.99,
          "image": "https://example.com/iphone.png"
        }
        """

        let data = Data(json.utf8)
        let dto = try JSONDecoder().decode(ProductDTO.self, from: data)

        #expect(dto.usItemId == "123")
        #expect(dto.name == "iPhone")
        #expect(dto.price == 999.99)
        #expect(dto.image == "https://example.com/iphone.png")
    }

    @MainActor
    @Test
    func decode_acceptsNullOptionalFields() async throws {
        let json = """
        {
          "usItemId": null,
          "name": null,
          "price": null,
          "image": null
        }
        """

        let data = Data(json.utf8)
        let dto = try JSONDecoder().decode(ProductDTO.self, from: data)

        #expect(dto.usItemId == nil)
        #expect(dto.name == nil)
        #expect(dto.price == nil)
        #expect(dto.image == nil)
    }
}
