//
//  SearchTermModel+Mapping.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

extension SearchTermModel {
    var toDomainModel: SearchTerm {
        SearchTerm(
            id: id,
            keyword: keyword,
            searchedAt: searchedAt
        )
    }
}

extension SearchTerm {
    var toDataModel: SearchTermModel {
        SearchTermModel(
            id: id,
            keyword: keyword,
            searchedAt: searchedAt
        )
    }
}
