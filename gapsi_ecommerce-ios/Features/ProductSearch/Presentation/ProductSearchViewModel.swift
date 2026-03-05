//
//  ProductSearchViewModel.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

@Observable
final class ProductSearchViewModel {
    var state: ProductSearchViewState = .idle
    var searchText = ""
    var products: [Product] = []
    var isLoadingMore = false

    private let searchProductsUseCase: SearchProductsUseCaseProtocol
    private let saveSearchTermUseCase: SaveSearchTermUseCaseProtocol
    private let deleteSearchTermUseCase: DeleteSearchTermUseCaseProtocol
    private var currentPage = 1
    private var maxPage = 1

    init(
        searchProductsUseCase: SearchProductsUseCaseProtocol,
        saveSearchTermUseCase: SaveSearchTermUseCaseProtocol,
        deleteSearchTermUseCase: DeleteSearchTermUseCaseProtocol
    ) {
        self.searchProductsUseCase = searchProductsUseCase
        self.saveSearchTermUseCase = saveSearchTermUseCase
        self.deleteSearchTermUseCase = deleteSearchTermUseCase
    }

    func search() async {
        let keyword = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !keyword.isEmpty else { return }

        saveSearchTerm(keyword)

        products = []
        currentPage = 1
        maxPage = 1
        state = .loading

        await performSearch(
            keyword: keyword,
            page: 1
        )
    }

    func loadMoreIfNeeded(currentItem: Product) async {
        guard let lastProduct = products.last,
              currentItem.id == lastProduct.id,
              currentPage < maxPage,
              !isLoadingMore,
              case .loaded = state else {
            return
        }

        isLoadingMore = true
        let nextPage = currentPage + 1

        await performSearch(
            keyword: searchText,
            page: nextPage
        )

        isLoadingMore = false
    }

    func deleteSearchTerm(keyword: String) {
        try? deleteSearchTermUseCase.execute(keyword: keyword)
    }
}

// MARK: - Private Methods

private extension ProductSearchViewModel {
    func performSearch(
        keyword: String,
        page: Int
    ) async {
        do {
            let result = try await searchProductsUseCase.execute(
                keyword: keyword,
                page: page
            )
            products.append(contentsOf: result.products)
            currentPage = result.currentPage
            maxPage = result.maxPage
            state = .loaded
        } catch {
            if products.isEmpty {
                state = .failed(error.localizedDescription)
            }
        }
    }

    func saveSearchTerm(_ keyword: String) {
        try? saveSearchTermUseCase.execute(keyword: keyword)
    }
}
