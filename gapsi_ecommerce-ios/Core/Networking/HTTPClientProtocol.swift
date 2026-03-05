//
//  HTTPClientProtocol.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

/// Contract for HTTP operations. Repositories inject this protocol.
protocol HTTPClientProtocol {
    func get<T: Decodable>(
        _ url: URL,
        headers: [String: String]
    ) async throws(NetworkError) -> T
}
