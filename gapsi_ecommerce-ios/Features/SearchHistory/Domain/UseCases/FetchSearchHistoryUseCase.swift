//
//  FetchSearchHistoryUseCase.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

protocol FetchSearchHistoryUseCaseProtocol {
    func execute() throws -> [SearchTerm]
}

struct FetchSearchHistoryUseCase: FetchSearchHistoryUseCaseProtocol {
    private let repository: SearchHistoryRepositoryProtocol

    init(repository: SearchHistoryRepositoryProtocol) {
        self.repository = repository
    }

    func execute() throws -> [SearchTerm] {
        try repository.fetchAll()
    }
}
