//
//  SearchSuggestionsView.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import SwiftUI

struct SearchSuggestionsView: View {
    let searchHistory: [SearchTerm]
    let onSelect: (SearchTerm) -> Void
    let onDelete: (SearchTerm) -> Void

    var body: some View {
        ForEach(searchHistory) { term in
            HStack {
                Button {
                    onSelect(term)
                } label: {
                    Label(
                        term.keyword,
                        systemImage: "clock.arrow.circlepath"
                    )
                }

                Spacer()

                Button {
                    onDelete(term)
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            .searchCompletion(term.keyword)
        }
    }
}
