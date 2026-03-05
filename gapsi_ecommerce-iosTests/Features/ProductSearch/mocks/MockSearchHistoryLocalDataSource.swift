//
//  MockSearchHistoryLocalDataSource.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
@testable import gapsi_ecommerce_ios

final class MockSearchHistoryLocalDataSource: SearchHistoryLocalDataSourceProtocol {
    var savedTerms: [SearchTerm] = []
    var deletedKeywords: [String] = []
    var saveError: Error?
    var deleteError: Error?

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
