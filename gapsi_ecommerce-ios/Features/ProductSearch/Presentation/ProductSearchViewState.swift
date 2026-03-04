//
//  ProductSearchViewState.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

enum ProductSearchViewState {
    case idle
    case loading
    case loaded
    case failed(String)
}
