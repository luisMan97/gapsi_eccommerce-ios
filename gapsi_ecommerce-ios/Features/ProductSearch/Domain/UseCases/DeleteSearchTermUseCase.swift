//
//  DeleteSearchTermUseCase.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation

protocol DeleteSearchTermUseCaseProtocol {
    func execute(keyword: String) throws
}

struct DeleteSearchTermUseCase: DeleteSearchTermUseCaseProtocol {
    private let repository: ProductSearchRepositoryProtocol

    init(repository: ProductSearchRepositoryProtocol) {
        self.repository = repository
    }

    func execute(keyword: String) throws {
        try repository.delete(keyword: keyword)
    }
}
