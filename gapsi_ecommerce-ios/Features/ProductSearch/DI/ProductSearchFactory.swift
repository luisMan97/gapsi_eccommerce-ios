//
//  ProductSearchFactory.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import SwiftUI

enum ProductSearchFactory {
    static func getProductSearchView() -> some View {
        let httpClient = HTTPClient(timeoutInterval: 30.0)
        let repository = ProductSearchRepository(httpClient: httpClient)
        let useCase = SearchProductsUseCase(repository: repository)
        let viewModel = ProductSearchViewModel(useCase: useCase)
        return ProductSearchView(viewModel: viewModel)
    }
}
