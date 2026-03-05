//
//  MockProductSearchRemoteDataSource.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
@testable import gapsi_ecommerce_ios

final class MockProductSearchRemoteDataSource: ProductSearchRemoteDataSourceProtocol {
    struct Call {
        let keyword: String
        let page: Int
    }

    var calls: [Call] = []
    var result: Result<ProductSearchResult, NetworkError>

    init(result: Result<ProductSearchResult, NetworkError> = .failure(.general)) {
        self.result = result
    }

    func searchProducts(
        keyword: String,
        page: Int
    ) async throws(NetworkError) -> ProductSearchResult {
        calls.append(
            Call(
                keyword: keyword,
                page: page
            )
        )

        switch result {
        case .success(let value):
            return value
        case .failure(let error):
            throw error
        }
    }
}
