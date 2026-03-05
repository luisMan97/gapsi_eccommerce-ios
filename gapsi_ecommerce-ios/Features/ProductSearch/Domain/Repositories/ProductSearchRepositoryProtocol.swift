//
//  ProductSearchRepositoryProtocol.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

protocol ProductSearchRepositoryProtocol {
    func searchProducts(
        keyword: String,
        page: Int
    ) async throws(NetworkError) -> ProductSearchResult
    func save(_ term: SearchTerm) throws
    func delete(keyword: String) throws
}
