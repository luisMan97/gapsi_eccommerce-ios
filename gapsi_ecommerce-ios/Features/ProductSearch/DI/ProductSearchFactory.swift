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
        let useCase = SearchProductsUseCase(repository: repository)
        let viewModel = ProductSearchViewModel(
            useCase: useCase,
            modelContext: modelContainer.mainContext
        )
        return ProductSearchView(viewModel: viewModel)
    }
}
