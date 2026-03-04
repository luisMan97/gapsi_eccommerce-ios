//
//  NetworkError.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

enum NetworkError: Error {
    case general
    case nonHTTP
    case status(Int)
    case json
    case dataNotValid
    case invalidResponse
}
