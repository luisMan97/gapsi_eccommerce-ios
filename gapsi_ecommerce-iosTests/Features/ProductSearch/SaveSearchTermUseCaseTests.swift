//
//  SaveSearchTermUseCaseTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@Suite("SaveSearchTermUseCase")
struct SaveSearchTermUseCaseTests {
    @Test
    func execute_savesTermWithKeywordAndCurrentDate() throws {
        let repository = MockProductSearchRepository()
        let sut = SaveSearchTermUseCase(repository: repository)
        let before = Date()

        try sut.execute(keyword: "ps5")

        let after = Date()
        #expect(repository.savedTerms.count == 1)
        #expect(repository.savedTerms.first?.keyword == "ps5")

        guard let savedDate = repository.savedTerms.first?.searchedAt else {
            #expect(Bool(false))
            return
        }
        #expect(savedDate >= before)
        #expect(savedDate <= after)
    }
}
