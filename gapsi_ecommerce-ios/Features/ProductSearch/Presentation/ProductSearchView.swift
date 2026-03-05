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
                SearchHistoryView(
                    onSelect: { keyword in
                        viewModel.searchText = keyword
                        Task { await viewModel.search() }
                    },
                    onDelete: { keyword in
                        viewModel.deleteSearchTerm(keyword: keyword)
                    }
                )
            }
            .onSubmit(of: .search) {
                Task { await viewModel.search() }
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
