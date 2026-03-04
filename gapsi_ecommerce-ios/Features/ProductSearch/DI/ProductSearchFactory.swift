//
//  ProductSearchFactory.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import SwiftData
import SwiftUI

enum ProductSearchFactory {
    static func getProductSearchView(modelContainer: ModelContainer) -> some View {
        let httpClient = HTTPClient(timeoutInterval: 30.0)
        let repository = ProductSearchRepository(httpClient: httpClient)
        let searchUseCase = SearchProductsUseCase(repository: repository)

        let modelContext = ModelContext(modelContainer)
        let historyUseCases = SearchHistoryFactory.makeUseCases(modelContext: modelContext)

        let viewModel = ProductSearchViewModel(
            searchUseCase: searchUseCase,
            saveSearchTermUseCase: historyUseCases.save,
            fetchSearchHistoryUseCase: historyUseCases.fetch,
            deleteSearchTermUseCase: historyUseCases.delete
        )

        return ProductSearchView(viewModel: viewModel)
    }
}
