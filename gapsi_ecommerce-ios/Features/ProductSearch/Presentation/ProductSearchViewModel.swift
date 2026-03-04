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
    var searchHistory: [SearchTerm] = []

    private let searchUseCase: SearchProductsUseCaseProtocol
    private let saveSearchTermUseCase: SaveSearchTermUseCaseProtocol
    private let fetchSearchHistoryUseCase: FetchSearchHistoryUseCaseProtocol
    private let deleteSearchTermUseCase: DeleteSearchTermUseCaseProtocol
    private var currentPage = 1
    private var maxPage = 1

    init(
        searchUseCase: SearchProductsUseCaseProtocol,
        saveSearchTermUseCase: SaveSearchTermUseCaseProtocol,
        fetchSearchHistoryUseCase: FetchSearchHistoryUseCaseProtocol,
        deleteSearchTermUseCase: DeleteSearchTermUseCaseProtocol
    ) {
        self.searchUseCase = searchUseCase
        self.saveSearchTermUseCase = saveSearchTermUseCase
        self.fetchSearchHistoryUseCase = fetchSearchHistoryUseCase
        self.deleteSearchTermUseCase = deleteSearchTermUseCase
    }

    func search() async {
        let keyword = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !keyword.isEmpty else { return }

        products = []
        currentPage = 1
        maxPage = 1
        state = .loading

        saveSearchTerm(keyword)

        await performSearch(
            keyword: keyword,
            page: 1
        )
    }

    func fetchHistory() {
        do {
            searchHistory = try fetchSearchHistoryUseCase.execute()
        } catch {
            searchHistory = []
        }
    }

    func selectSuggestion(_ term: SearchTerm) {
        searchText = term.keyword
        Task {
            await search()
        }
    }

    func deleteHistoryItem(_ term: SearchTerm) {
        do {
            try deleteSearchTermUseCase.execute(term)
            searchHistory.removeAll { $0.id == term.id }
        } catch {
            // Silent failure for non-critical operation
        }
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
            let result = try await searchUseCase.execute(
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
        do {
            try saveSearchTermUseCase.execute(keyword: keyword)
        } catch {
            // Silent failure for non-critical operation
        }
    }
}
