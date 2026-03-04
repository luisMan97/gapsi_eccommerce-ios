//
//  SearchHistoryFactory.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation
import SwiftData

enum SearchHistoryFactory {
    struct UseCases {
        let save: SaveSearchTermUseCaseProtocol
        let fetch: FetchSearchHistoryUseCaseProtocol
        let delete: DeleteSearchTermUseCaseProtocol
    }

    static func makeUseCases(modelContext: ModelContext) -> UseCases {
        let repository = SearchHistoryRepository(modelContext: modelContext)
        return UseCases(
            save: SaveSearchTermUseCase(repository: repository),
            fetch: FetchSearchHistoryUseCase(repository: repository),
            delete: DeleteSearchTermUseCase(repository: repository)
        )
    }
}
