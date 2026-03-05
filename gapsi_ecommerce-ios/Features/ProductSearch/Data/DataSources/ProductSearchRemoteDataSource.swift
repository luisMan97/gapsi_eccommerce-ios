//
//  ProductSearchRemoteDataSource.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation

protocol ProductSearchRemoteDataSourceProtocol {
    func searchProducts(
        keyword: String,
        page: Int
    ) async throws(NetworkError) -> ProductSearchResult
}

struct ProductSearchRemoteDataSource: ProductSearchRemoteDataSourceProtocol {
    private let httpClient: HTTPClientProtocol

    init(httpClient: HTTPClientProtocol) {
        self.httpClient = httpClient
    }

    func searchProducts(
        keyword: String,
        page: Int
    ) async throws(NetworkError) -> ProductSearchResult {
        let url = buildURL(
            keyword: keyword,
            page: page
        )

        let response: WalmartSearchResponseDTO = try await httpClient.get(
            url,
            headers: apiHeaders
        )

        let searchResult = response.item.props.pageProps.initialData.searchResult

        guard let itemStack = searchResult.itemStacks.first else {
            throw .invalidResponse
        }

        let products = itemStack.items.compactMap { $0.toDomainModel }

        return ProductSearchResult(
            products: products,
            currentPage: page,
            maxPage: searchResult.paginationV2.maxPage
        )
    }
}

// MARK: - Private Computed Properties

private extension ProductSearchRemoteDataSource {
    var apiHeaders: [String: String] {
        [
            "x-rapidapi-key": "fce0e15738msh6a87c0c9db9505cp14b74fjsn54bc768f3bc7",
            "x-rapidapi-host": "axesso-walmart-data-service.p.rapidapi.com"
        ]
    }
}

// MARK: - Private Methods

private extension ProductSearchRemoteDataSource {
    func buildURL(
        keyword: String,
        page: Int
    ) -> URL {
        URL.walmartSearch.appending(queryItems: [
            URLQueryItem(
                name: "keyword",
                value: keyword
            ),
            URLQueryItem(
                name: "page",
                value: String(page)
            ),
            URLQueryItem(
                name: "sortBy",
                value: "best_match"
            )
        ])
    }
}
