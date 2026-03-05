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
        let remoteDataSource = ProductSearchRemoteDataSource(httpClient: httpClient)
        let localDataSource = SearchHistoryLocalDataSource(modelContext: modelContainer.mainContext)
        let repository = ProductSearchRepository(
            remoteDataSource: remoteDataSource,
            localDataSource: localDataSource
        )
        let searchProductsUseCase = SearchProductsUseCase(repository: repository)

        let saveSearchTermUseCase = SaveSearchTermUseCase(repository: repository)
        let deleteSearchTermUseCase = DeleteSearchTermUseCase(repository: repository)

        let viewModel = ProductSearchViewModel(
            searchProductsUseCase: searchProductsUseCase,
            saveSearchTermUseCase: saveSearchTermUseCase,
            deleteSearchTermUseCase: deleteSearchTermUseCase
        )
        return ProductSearchView(viewModel: viewModel)
    }
}
