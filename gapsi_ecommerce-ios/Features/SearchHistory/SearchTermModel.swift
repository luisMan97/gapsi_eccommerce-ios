//
//  SearchTermModel.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation
import SwiftData

@Model
final class SearchTermModel {
    @Attribute(.unique) var keyword: String
    var searchedAt: Date

    init(
        keyword: String,
        searchedAt: Date
    ) {
        self.keyword = keyword
        self.searchedAt = searchedAt
    }
}
