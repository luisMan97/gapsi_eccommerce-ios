//
//  MockHTTPClient.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
@testable import gapsi_ecommerce_ios

final class MockHTTPClient: HTTPClientProtocol {
    var getCallCount = 0
    var receivedURL: URL?
    var receivedHeaders: [String: String]?
    var getResult: Result<Any, NetworkError> = .failure(.general)

    func get<T: Decodable>(
        _ url: URL,
        headers: [String: String]
    ) async throws(NetworkError) -> T {
        getCallCount += 1
        receivedURL = url
        receivedHeaders = headers

        switch getResult {
        case .success(let value):
            guard let typedValue = value as? T else {
                throw .general
            }
            return typedValue
        case .failure(let error):
            throw error
        }
    }
}
