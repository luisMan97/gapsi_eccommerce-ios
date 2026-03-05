//
//  SearchTermModelMappingTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@MainActor
@Suite("SearchTermModel+Mapping")
struct SearchTermModelMappingTests {
    @Test
    func toDomainModel_mapsModelIntoDomainEntity() {
        let date = Date(timeIntervalSince1970: 123)
        let model = SearchTermModel(
            keyword: "iphone",
            searchedAt: date
        )

        let domain = model.toDomainModel

        #expect(domain.keyword == "iphone")
        #expect(domain.searchedAt == date)
    }

    @Test
    func toDataModel_mapsDomainEntityIntoModel() {
        let date = Date(timeIntervalSince1970: 456)
        let term = SearchTerm(
            keyword: "watch",
            searchedAt: date
        )

        let model = term.toDataModel

        #expect(model.keyword == "watch")
        #expect(model.searchedAt == date)
    }
}
