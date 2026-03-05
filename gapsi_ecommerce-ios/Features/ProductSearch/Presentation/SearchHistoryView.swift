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

    let onSelect: (String) -> Void
    let onDelete: (String) -> Void

    var body: some View {
        ForEach(searchHistory) { term in
            Button {
                onSelect(term.keyword)
            } label: {
                HStack {
                    Label(
                        term.keyword,
                        systemImage: "clock.arrow.circlepath"
                    )

                    Spacer()

                    Button {
                        onDelete(term.keyword)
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
