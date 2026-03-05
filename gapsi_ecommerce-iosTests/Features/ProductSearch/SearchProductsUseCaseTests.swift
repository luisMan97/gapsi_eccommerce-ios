//
//  SearchProductsUseCaseTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@Suite("SearchProductsUseCase")
struct SearchProductsUseCaseTests {
    @MainActor
    @Test
    func execute_returnsRepositoryResult() async throws {
        let repository = MockProductSearchRepository()
        repository.searchResult = .success(
            ProductSearchResult(
                products: [
                    Product(
                        id: "TV1",
                        name: "TV",
                        price: 799,
                        imageURL: nil
                    )
                ],
                currentPage: 1,
                maxPage: 4
            )
        )
        let sut = SearchProductsUseCase(repository: repository)

        let result = try await sut.execute(
            keyword: "tv",
            page: 1
        )

        #expect(repository.searchCalls.count == 1)
        #expect(repository.searchCalls.first?.keyword == "tv")
        #expect(repository.searchCalls.first?.page == 1)
        #expect(result.products.count == 1)
        #expect(result.maxPage == 4)
    }
}
