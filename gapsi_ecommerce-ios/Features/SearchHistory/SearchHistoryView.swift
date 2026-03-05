//
//  SearchHistoryView.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import SwiftData
import SwiftUI

struct SearchHistoryView: View {
    @Query(sort: \SearchTermModel.searchedAt, order: .reverse)
    private var searchHistory: [SearchTermModel]
    @Environment(\.modelContext) private var modelContext

    let onSelect: (String) -> Void

    var body: some View {
        ForEach(searchHistory) { term in
            Button {
                term.searchedAt = .now
                onSelect(term.keyword)
            } label: {
                HStack {
                    Label(
                        term.keyword,
                        systemImage: "clock.arrow.circlepath"
                    )

                    Spacer()

                    Button {
                        modelContext.delete(term)
                        if modelContext.hasChanges {
                            try? modelContext.save()
                        }
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .searchCompletion(term.keyword)
        }
    }
}
