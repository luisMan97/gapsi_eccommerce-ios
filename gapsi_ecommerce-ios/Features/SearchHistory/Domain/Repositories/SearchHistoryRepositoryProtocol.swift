//
//  SearchHistoryRepositoryProtocol.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

protocol SearchHistoryRepositoryProtocol {
    func save(_ term: SearchTerm) throws
    func fetchAll() throws -> [SearchTerm]
    func delete(_ term: SearchTerm) throws
}
