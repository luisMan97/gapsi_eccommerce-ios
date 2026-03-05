//
//  WalmartSearchResponseDTOTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@Suite("WalmartSearchResponseDTO")
struct WalmartSearchResponseDTOTests {
    @MainActor
    @Test
    func decode_parsesNestedResponse() async throws {
        let json = """
        {
          "item": {
            "props": {
              "pageProps": {
                "initialData": {
                  "searchResult": {
                    "itemStacks": [
                      {
                        "items": [
                          {
                            "usItemId": "ABC",
                            "name": "Apple Watch",
                            "price": 299.0,
                            "image": "https://example.com/watch.png"
                          }
                        ]
                      }
                    ],
                    "paginationV2": {
                      "maxPage": 5
                    }
                  }
                }
              }
            }
          }
        }
        """

        let data = Data(json.utf8)
        let dto = try JSONDecoder().decode(WalmartSearchResponseDTO.self, from: data)

        let searchResult = dto.item.props.pageProps.initialData.searchResult
        #expect(searchResult.itemStacks.count == 1)
        #expect(searchResult.itemStacks.first?.items.count == 1)
        #expect(searchResult.paginationV2.maxPage == 5)
    }
}
