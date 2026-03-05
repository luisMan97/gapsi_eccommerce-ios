//
//  MockProductSearchRepository.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
@testable import gapsi_ecommerce_ios

final class MockProductSearchRepository: ProductSearchRepositoryProtocol {
    struct SearchCall {
        let keyword: String
        let page: Int
    }

    var searchCalls: [SearchCall] = []
    var savedTerms: [SearchTerm] = []
    var deletedKeywords: [String] = []

    var searchResult: Result<ProductSearchResult, NetworkError> = .failure(.general)
    var saveError: Error?
    var deleteError: Error?

    func searchProducts(
        keyword: String,
        page: Int
    ) async throws(NetworkError) -> ProductSearchResult {
        searchCalls.append(
            SearchCall(
                keyword: keyword,
                page: page
            )
        )

        switch searchResult {
        case .success(let result):
            return result
        case .failure(let error):
            throw error
        }
    }

    func save(_ term: SearchTerm) throws {
        if let saveError {
            throw saveError
        }
        savedTerms.append(term)
    }

    func delete(keyword: String) throws {
        if let deleteError {
            throw deleteError
        }
        deletedKeywords.append(keyword)
    }
}
