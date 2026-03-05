//
//  ProductSearchRepository.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

struct ProductSearchRepository: ProductSearchRepositoryProtocol {
    private let remoteDataSource: ProductSearchRemoteDataSourceProtocol
    private let localDataSource: SearchHistoryLocalDataSourceProtocol

    init(
        remoteDataSource: ProductSearchRemoteDataSourceProtocol,
        localDataSource: SearchHistoryLocalDataSourceProtocol
    ) {
        self.remoteDataSource = remoteDataSource
        self.localDataSource = localDataSource
    }

    init(localDataSource: SearchHistoryLocalDataSourceProtocol) {
        self.remoteDataSource = UnavailableProductSearchRemoteDataSource()
        self.localDataSource = localDataSource
    }

    func searchProducts(
        keyword: String,
        page: Int
    ) async throws(NetworkError) -> ProductSearchResult {
        try await remoteDataSource.searchProducts(
            keyword: keyword,
            page: page
        )
    }

    func save(_ term: SearchTerm) throws {
        try localDataSource.save(term)
    }

    func delete(keyword: String) throws {
        try localDataSource.delete(keyword: keyword)
    }
}

private struct UnavailableProductSearchRemoteDataSource: ProductSearchRemoteDataSourceProtocol {
    func searchProducts(
        keyword: String,
        page: Int
    ) async throws(NetworkError) -> ProductSearchResult {
        throw .general
    }
}
