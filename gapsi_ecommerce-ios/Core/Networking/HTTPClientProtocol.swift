//
//  HTTPClientProtocol.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

/// Contract for HTTP operations. Repositories inject this protocol.
@preconcurrency
protocol HTTPClientProtocol {
    func get<T: Decodable>(
        _ url: URL,
        headers: [String: String],
        as type: T.Type
    ) async throws(NetworkError) -> T
}
