//
//  SearchHistoryRepository.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation
import SwiftData

struct SearchHistoryRepository: SearchHistoryRepositoryProtocol {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func save(_ term: SearchTerm) throws {
        let keyword = term.keyword
        let descriptor = FetchDescriptor<SearchTermModel>(
            predicate: #Predicate { $0.keyword == keyword }
        )
        let existing = try modelContext.fetch(descriptor)

        if let existingModel = existing.first {
            existingModel.searchedAt = term.searchedAt
        } else {
            modelContext.insert(term.toDataModel)
        }

        try modelContext.save()
    }

    func fetchAll() throws -> [SearchTerm] {
        let descriptor = FetchDescriptor<SearchTermModel>(
            sortBy: [SortDescriptor(\.searchedAt, order: .reverse)]
        )
        let models = try modelContext.fetch(descriptor)
        return models.map { $0.toDomainModel }
    }

    func delete(_ term: SearchTerm) throws {
        let keyword = term.keyword
        let descriptor = FetchDescriptor<SearchTermModel>(
            predicate: #Predicate { $0.keyword == keyword }
        )
        let models = try modelContext.fetch(descriptor)

        for model in models {
            modelContext.delete(model)
        }

        try modelContext.save()
    }
}
