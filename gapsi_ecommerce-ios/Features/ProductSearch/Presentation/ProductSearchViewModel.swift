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

    private let useCase: SearchProductsUseCaseProtocol
    private var currentPage = 1
    private var maxPage = 1

    init(useCase: SearchProductsUseCaseProtocol) {
        self.useCase = useCase
    }

    func search() async {
        let keyword = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !keyword.isEmpty else { return }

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
}

// MARK: - Private Methods

private extension ProductSearchViewModel {
    func performSearch(
        keyword: String,
        page: Int
    ) async {
        do {
            let result = try await useCase.execute(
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
}
