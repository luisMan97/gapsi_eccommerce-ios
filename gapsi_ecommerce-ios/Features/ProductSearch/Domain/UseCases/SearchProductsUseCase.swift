//
//  SearchProductsUseCase.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

protocol SearchProductsUseCaseProtocol {
    func execute(
        keyword: String,
        page: Int
    ) async throws -> ProductSearchResult
}

struct SearchProductsUseCase: SearchProductsUseCaseProtocol {
    private let repository: ProductSearchRepositoryProtocol

    init(repository: ProductSearchRepositoryProtocol) {
        self.repository = repository
    }

    func execute(
        keyword: String,
        page: Int
    ) async throws -> ProductSearchResult {
        try await repository.searchProducts(
            keyword: keyword,
            page: page
        )
    }
}
