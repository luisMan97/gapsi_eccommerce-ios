//
//  ProductSearchViewModelTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@MainActor
@Suite("ProductSearchViewModel")
struct ProductSearchViewModelTests {
    struct LocalizedFailure: LocalizedError {
        var errorDescription: String? {
            "search failed"
        }
    }

    @Test
    func search_withEmptyKeyword_doesNotTriggerUseCases() async {
        let searchUseCase = MockSearchProductsUseCase(
            defaultResult: .success(makeResult())
        )
        let saveUseCase = MockSaveSearchTermUseCase()
        let deleteUseCase = MockDeleteSearchTermUseCase()
        let sut = ProductSearchViewModel(
            searchProductsUseCase: searchUseCase,
            saveSearchTermUseCase: saveUseCase,
            deleteSearchTermUseCase: deleteUseCase
        )
        sut.searchText = "   "

        await sut.search()

        #expect(saveUseCase.receivedKeywords.isEmpty)
        #expect(searchUseCase.calls.isEmpty)
        #expect(sut.products.isEmpty)
        switch sut.state {
        case .idle:
            #expect(Bool(true))
        default:
            #expect(Bool(false))
        }
    }

    @Test
    func search_success_setsLoadedStateAndStoresProducts() async {
        let searchUseCase = MockSearchProductsUseCase(
            defaultResult: .success(
                makeResult(
                    products: [
                        makeProduct(
                            id: "P1",
                            name: "Laptop"
                        )
                    ],
                    currentPage: 1,
                    maxPage: 2
                )
            )
        )
        let saveUseCase = MockSaveSearchTermUseCase()
        let deleteUseCase = MockDeleteSearchTermUseCase()
        let sut = ProductSearchViewModel(
            searchProductsUseCase: searchUseCase,
            saveSearchTermUseCase: saveUseCase,
            deleteSearchTermUseCase: deleteUseCase
        )
        sut.searchText = "  laptop  "

        await sut.search()

        #expect(saveUseCase.receivedKeywords == ["laptop"])
        #expect(searchUseCase.calls.count == 1)
        #expect(searchUseCase.calls.first?.keyword == "laptop")
        #expect(searchUseCase.calls.first?.page == 1)
        #expect(sut.products.count == 1)
        #expect(sut.products.first?.id == "P1")
        switch sut.state {
        case .loaded:
            #expect(Bool(true))
        default:
            #expect(Bool(false))
        }
    }

    @Test
    func search_failure_withNoProducts_setsFailedState() async {
        let searchUseCase = MockSearchProductsUseCase(
            defaultResult: .failure(LocalizedFailure())
        )
        let saveUseCase = MockSaveSearchTermUseCase()
        let deleteUseCase = MockDeleteSearchTermUseCase()
        let sut = ProductSearchViewModel(
            searchProductsUseCase: searchUseCase,
            saveSearchTermUseCase: saveUseCase,
            deleteSearchTermUseCase: deleteUseCase
        )
        sut.searchText = "camera"

        await sut.search()

        switch sut.state {
        case .failed(let message):
            #expect(message == "search failed")
        default:
            #expect(Bool(false))
        }
        #expect(sut.products.isEmpty)
    }

    @Test
    func loadMoreIfNeeded_whenCurrentItemIsLastAndHasMore_loadsNextPage() async {
        let firstProduct = makeProduct(
            id: "P1",
            name: "Console"
        )
        let secondProduct = makeProduct(
            id: "P2",
            name: "Controller"
        )

        let searchUseCase = MockSearchProductsUseCase(
            defaultResult: .failure(MockSearchProductsUseCase.MockError.unconfigured)
        )
        searchUseCase.queuedResults = [
            .success(
                makeResult(
                    products: [firstProduct],
                    currentPage: 1,
                    maxPage: 2
                )
            ),
            .success(
                makeResult(
                    products: [secondProduct],
                    currentPage: 2,
                    maxPage: 2
                )
            )
        ]

        let saveUseCase = MockSaveSearchTermUseCase()
        let deleteUseCase = MockDeleteSearchTermUseCase()
        let sut = ProductSearchViewModel(
            searchProductsUseCase: searchUseCase,
            saveSearchTermUseCase: saveUseCase,
            deleteSearchTermUseCase: deleteUseCase
        )
        sut.searchText = "console"

        await sut.search()
        await sut.loadMoreIfNeeded(currentItem: firstProduct)

        #expect(searchUseCase.calls.count == 2)
        #expect(searchUseCase.calls[1].page == 2)
        #expect(searchUseCase.calls[1].keyword == "console")
        #expect(sut.products.count == 2)
        #expect(sut.products.last?.id == "P2")
        #expect(sut.isLoadingMore == false)
    }

    @Test
    func loadMoreIfNeeded_whenCurrentItemIsNotLast_doesNothing() async {
        let firstProduct = makeProduct(
            id: "P1",
            name: "Phone"
        )
        let secondProduct = makeProduct(
            id: "P2",
            name: "Case"
        )

        let searchUseCase = MockSearchProductsUseCase(
            defaultResult: .failure(MockSearchProductsUseCase.MockError.unconfigured)
        )
        searchUseCase.queuedResults = [
            .success(
                makeResult(
                    products: [firstProduct, secondProduct],
                    currentPage: 1,
                    maxPage: 3
                )
            )
        ]

        let saveUseCase = MockSaveSearchTermUseCase()
        let deleteUseCase = MockDeleteSearchTermUseCase()
        let sut = ProductSearchViewModel(
            searchProductsUseCase: searchUseCase,
            saveSearchTermUseCase: saveUseCase,
            deleteSearchTermUseCase: deleteUseCase
        )
        sut.searchText = "phone"

        await sut.search()
        await sut.loadMoreIfNeeded(currentItem: firstProduct)

        #expect(searchUseCase.calls.count == 1)
        #expect(sut.products.count == 2)
    }

    @Test
    func deleteSearchTerm_delegatesToUseCase() {
        let searchUseCase = MockSearchProductsUseCase(
            defaultResult: .success(makeResult())
        )
        let saveUseCase = MockSaveSearchTermUseCase()
        let deleteUseCase = MockDeleteSearchTermUseCase()
        let sut = ProductSearchViewModel(
            searchProductsUseCase: searchUseCase,
            saveSearchTermUseCase: saveUseCase,
            deleteSearchTermUseCase: deleteUseCase
        )

        sut.deleteSearchTerm(keyword: "watch")

        #expect(deleteUseCase.receivedKeywords == ["watch"])
    }
}

// MARK: - Private Methods

private extension ProductSearchViewModelTests {
    func makeProduct(
        id: String = "P",
        name: String = "Product"
    ) -> Product {
        Product(
            id: id,
            name: name,
            price: 1,
            imageURL: nil
        )
    }

    func makeResult(
        products: [Product] = [],
        currentPage: Int = 1,
        maxPage: Int = 1
    ) -> ProductSearchResult {
        ProductSearchResult(
            products: products,
            currentPage: currentPage,
            maxPage: maxPage
        )
    }
}
