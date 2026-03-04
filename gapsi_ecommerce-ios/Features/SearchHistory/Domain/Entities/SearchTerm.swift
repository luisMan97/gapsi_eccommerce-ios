//
//  SearchTerm.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

struct SearchTerm: Identifiable {
    let id: UUID
    let keyword: String
    let searchedAt: Date
}
