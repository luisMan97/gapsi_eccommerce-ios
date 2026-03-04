//
//  SaveSearchTermUseCase.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

protocol SaveSearchTermUseCaseProtocol {
    func execute(keyword: String) throws
}

struct SaveSearchTermUseCase: SaveSearchTermUseCaseProtocol {
    private let repository: SearchHistoryRepositoryProtocol

    init(repository: SearchHistoryRepositoryProtocol) {
        self.repository = repository
    }

    func execute(keyword: String) throws {
        let term = SearchTerm(
            id: UUID(),
            keyword: keyword,
            searchedAt: Date()
        )
        try repository.save(term)
    }
}
