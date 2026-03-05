//
//  ProductSearchRepositoryTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@Suite("ProductSearchRepository")
struct ProductSearchRepositoryTests {
    @MainActor
    @Test
    func searchProducts_delegatesToRemoteDataSource() async throws {
        let expected = ProductSearchResult(
            products: [
                Product(
                    id: "P1",
                    name: "Headphones",
                    price: 99,
                    imageURL: nil
                )
            ],
            currentPage: 3,
            maxPage: 10
        )
        let remote = MockProductSearchRemoteDataSource(result: .success(expected))
        let local = MockSearchHistoryLocalDataSource()
        let sut = ProductSearchRepository(
            remoteDataSource: remote,
            localDataSource: local
        )

        let result = try await sut.searchProducts(
            keyword: "headphones",
            page: 3
        )

        #expect(remote.calls.count == 1)
        #expect(remote.calls.first?.keyword == "headphones")
        #expect(remote.calls.first?.page == 3)
        #expect(result.products.count == 1)
        #expect(result.currentPage == 3)
        #expect(result.maxPage == 10)
    }

    @Test
    func save_delegatesToLocalDataSource() throws {
        let remote = MockProductSearchRemoteDataSource()
        let local = MockSearchHistoryLocalDataSource()
        let sut = ProductSearchRepository(
            remoteDataSource: remote,
            localDataSource: local
        )

        let term = SearchTerm(
            keyword: "ipad",
            searchedAt: Date()
        )

        try sut.save(term)

        #expect(local.savedTerms.count == 1)
        #expect(local.savedTerms.first?.keyword == "ipad")
    }

    @Test
    func delete_delegatesToLocalDataSource() throws {
        let remote = MockProductSearchRemoteDataSource()
        let local = MockSearchHistoryLocalDataSource()
        let sut = ProductSearchRepository(
            remoteDataSource: remote,
            localDataSource: local
        )

        try sut.delete(keyword: "macbook")

        #expect(local.deletedKeywords.count == 1)
        #expect(local.deletedKeywords.first == "macbook")
    }

    @MainActor
    @Test
    func localOnlyInitializer_throwsGeneralOnSearchProducts() async {
        let local = MockSearchHistoryLocalDataSource()
        let sut = ProductSearchRepository(localDataSource: local)

        do {
            _ = try await sut.searchProducts(
                keyword: "keyboard",
                page: 1
            )
            #expect(Bool(false))
        } catch {
            switch error {
            case .general:
                #expect(Bool(true))
            default:
                #expect(Bool(false))
            }
        }
    }
}
