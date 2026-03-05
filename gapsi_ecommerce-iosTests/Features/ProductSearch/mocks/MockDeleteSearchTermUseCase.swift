//
//  MockDeleteSearchTermUseCase.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
@testable import gapsi_ecommerce_ios

final class MockDeleteSearchTermUseCase: DeleteSearchTermUseCaseProtocol {
    var receivedKeywords: [String] = []
    var executeError: Error?

    func execute(keyword: String) throws {
        if let executeError {
            throw executeError
        }
        receivedKeywords.append(keyword)
    }
}
