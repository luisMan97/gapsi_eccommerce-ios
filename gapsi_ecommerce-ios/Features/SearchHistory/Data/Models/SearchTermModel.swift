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
    var id: UUID
    @Attribute(.unique) var keyword: String
    var searchedAt: Date

    init(
        id: UUID = UUID(),
        keyword: String,
        searchedAt: Date
    ) {
        self.id = id
        self.keyword = keyword
        self.searchedAt = searchedAt
    }
}
