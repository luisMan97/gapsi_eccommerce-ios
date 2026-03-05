//
//  SearchHistoryLocalDataSource.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 05/03/26.
//

import Foundation
import SwiftData

protocol SearchHistoryLocalDataSourceProtocol {
    func save(_ term: SearchTerm) throws
    func delete(keyword: String) throws
}

struct SearchHistoryLocalDataSource: SearchHistoryLocalDataSourceProtocol {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func save(_ term: SearchTerm) throws {
        let keyword = term.keyword
        let fetch = FetchDescriptor<SearchTermModel>(
            predicate: #Predicate { $0.keyword == keyword }
        )

        if let existing = try modelContext.fetch(fetch).first {
            existing.searchedAt = term.searchedAt
        } else {
            modelContext.insert(term.toDataModel)
        }

        if modelContext.hasChanges {
            try modelContext.save()
        }
    }

    func delete(keyword: String) throws {
        let fetch = FetchDescriptor<SearchTermModel>(
            predicate: #Predicate { $0.keyword == keyword }
        )
        guard let existing = try modelContext.fetch(fetch).first else { return }

        modelContext.delete(existing)

        if modelContext.hasChanges {
            try modelContext.save()
        }
    }
}
