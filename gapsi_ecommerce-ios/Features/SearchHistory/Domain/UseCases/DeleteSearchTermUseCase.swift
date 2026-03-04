//
//  DeleteSearchTermUseCase.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

protocol DeleteSearchTermUseCaseProtocol {
    func execute(_ term: SearchTerm) throws
}

struct DeleteSearchTermUseCase: DeleteSearchTermUseCaseProtocol {
    private let repository: SearchHistoryRepositoryProtocol

    init(repository: SearchHistoryRepositoryProtocol) {
        self.repository = repository
    }

    func execute(_ term: SearchTerm) throws {
        try repository.delete(term)
    }
}
