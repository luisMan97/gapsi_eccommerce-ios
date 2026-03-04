//
//  URL+Constants.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

// MARK: - Base URLs

private extension URL {
    static let walmartBaseURL = URL(string: "https://axesso-walmart-data-service.p.rapidapi.com")!
}

// MARK: - ProductSearch endpoints

extension URL {
    static let walmartSearch = walmartBaseURL
        .appending(path: "wlm/walmart-search-by-keyword")
}
