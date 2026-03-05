//
//  ProductSearchRemoteDataSourceTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@MainActor
@Suite("ProductSearchRemoteDataSource")
struct ProductSearchRemoteDataSourceTests {
    @Test
    func searchProducts_returnsMappedResult() async throws {
        let httpClient = MockHTTPClient()
        let sut = ProductSearchRemoteDataSource(httpClient: httpClient)

        let response = WalmartSearchResponseDTO(
            item: .init(
                props: .init(
                    pageProps: .init(
                        initialData: .init(
                            searchResult: .init(
                                itemStacks: [
                                    .init(
                                        items: [
                                            ProductDTO(
                                                usItemId: "ID-1",
                                                name: "Console",
                                                price: 500,
                                                image: "https://example.com/console.png"
                                            )
                                        ]
                                    )
                                ],
                                paginationV2: .init(maxPage: 7)
                            )
                        )
                    )
                )
            )
        )
        httpClient.getResult = .success(response)

        let result = try await sut.searchProducts(
            keyword: "console",
            page: 2
        )

        #expect(result.products.count == 1)
        #expect(result.products.first?.id == "ID-1")
        #expect(result.currentPage == 2)
        #expect(result.maxPage == 7)

        #expect(httpClient.getCallCount == 1)
        guard let receivedURL = httpClient.receivedURL else {
            #expect(Bool(false))
            return
        }

        let components = URLComponents(
            url: receivedURL,
            resolvingAgainstBaseURL: false
        )
        let queryItems = components?.queryItems ?? []
        let queryValues = Dictionary(uniqueKeysWithValues: queryItems.map { ($0.name, $0.value ?? "") })

        #expect(receivedURL.absoluteString.contains("wlm/walmart-search-by-keyword"))
        #expect(queryValues["keyword"] == "console")
        #expect(queryValues["page"] == "2")
        #expect(queryValues["sortBy"] == "best_match")
        #expect(httpClient.receivedHeaders?["x-rapidapi-host"] == "axesso-walmart-data-service.p.rapidapi.com")
    }

    @Test
    func searchProducts_throwsInvalidResponse_whenItemStacksIsEmpty() async {
        let httpClient = MockHTTPClient()
        let sut = ProductSearchRemoteDataSource(httpClient: httpClient)

        let response = WalmartSearchResponseDTO(
            item: .init(
                props: .init(
                    pageProps: .init(
                        initialData: .init(
                            searchResult: .init(
                                itemStacks: [],
                                paginationV2: .init(maxPage: 1)
                            )
                        )
                    )
                )
            )
        )
        httpClient.getResult = .success(response)

        do {
            _ = try await sut.searchProducts(
                keyword: "tv",
                page: 1
            )
            #expect(Bool(false))
        } catch {
            switch error {
            case .invalidResponse:
                #expect(Bool(true))
            default:
                #expect(Bool(false))
            }
        }
    }
}
