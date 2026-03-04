//
//  ProductSearchView.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import SwiftUI

struct ProductSearchView: View {
    @State var viewModel: ProductSearchViewModel

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle:
                    ContentUnavailableView(
                        "Search Products",
                        systemImage: "magnifyingglass",
                        description: Text("Enter a keyword to search Walmart products.")
                    )
                case .loading:
                    ProgressView("Searching...")
                case .loaded:
                    productList
                case .failed(let message):
                    ContentUnavailableView(
                        "Error",
                        systemImage: "exclamationmark.triangle",
                        description: Text(message)
                    )
                }
            }
            .navigationTitle("Product Search")
            .searchable(
                text: $viewModel.searchText,
                prompt: "Search products..."
            )
            .searchSuggestions {
                if !viewModel.searchHistory.isEmpty {
                    SearchSuggestionsView(
                        searchHistory: viewModel.searchHistory,
                        onSelect: { term in
                            viewModel.selectSuggestion(term)
                        },
                        onDelete: { term in
                            viewModel.deleteHistoryItem(term)
                        }
                    )
                }
            }
            .onSubmit(of: .search) {
                Task {
                    await viewModel.search()
                }
            }
            .onChange(of: viewModel.searchText) {
                viewModel.fetchHistory()
            }
            .onAppear {
                viewModel.fetchHistory()
            }
        }
    }
}

// MARK: - Private Computed Properties

private extension ProductSearchView {
    var productList: some View {
        List {
            ForEach(viewModel.products) { product in
                ProductRowView(product: product)
                    .onAppear {
                        Task {
                            await viewModel.loadMoreIfNeeded(currentItem: product)
                        }
                    }
            }

            if viewModel.isLoadingMore {
                HStack {
                    Spacer()
                    ProgressView()
                    Spacer()
                }
            }
        }
    }
}
