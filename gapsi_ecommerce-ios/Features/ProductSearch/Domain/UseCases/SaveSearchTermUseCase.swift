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
    private let repository: ProductSearchRepositoryProtocol

    init(repository: ProductSearchRepositoryProtocol) {
        self.repository = repository
    }

    func execute(keyword: String) throws {
        let term = SearchTerm(
            keyword: keyword,
            searchedAt: .now
        )
        try repository.save(term)
    }
}
