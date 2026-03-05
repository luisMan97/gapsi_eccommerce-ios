//
//  DeleteSearchTermUseCaseTests.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import Testing
@testable import gapsi_ecommerce_ios

@Suite("DeleteSearchTermUseCase")
struct DeleteSearchTermUseCaseTests {
    @Test
    func execute_deletesKeywordInRepository() throws {
        let repository = MockProductSearchRepository()
        let sut = DeleteSearchTermUseCase(repository: repository)

        try sut.execute(keyword: "camera")

        #expect(repository.deletedKeywords.count == 1)
        #expect(repository.deletedKeywords.first == "camera")
    }
}
