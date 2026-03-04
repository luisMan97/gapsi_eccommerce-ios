//
//  Item.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 4/03/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
