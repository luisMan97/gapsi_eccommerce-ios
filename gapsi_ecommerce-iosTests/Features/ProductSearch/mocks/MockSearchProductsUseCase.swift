//
//  MockSearchProductsUseCase.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
@testable import gapsi_ecommerce_ios

final class MockSearchProductsUseCase: SearchProductsUseCaseProtocol {
    enum MockError: Error {
        case unconfigured
    }

    struct Call {
        let keyword: String
        let page: Int
    }

    var calls: [Call] = []
    var queuedResults: [Result<ProductSearchResult, Error>] = []
    var defaultResult: Result<ProductSearchResult, Error>

    init(
        defaultResult: Result<ProductSearchResult, Error> = .failure(MockError.unconfigured)
    ) {
        self.defaultResult = defaultResult
    }

    func execute(
        keyword: String,
        page: Int
    ) async throws -> ProductSearchResult {
        calls.append(
            Call(
                keyword: keyword,
                page: page
            )
        )

        let result: Result<ProductSearchResult, Error>
        if queuedResults.isEmpty {
            result = defaultResult
        } else {
            result = queuedResults.removeFirst()
        }

        switch result {
        case .success(let value):
            return value
        case .failure(let error):
            throw error
        }
    }
}
