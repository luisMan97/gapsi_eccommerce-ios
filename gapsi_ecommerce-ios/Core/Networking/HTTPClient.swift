//
//  HTTPClient.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

/// Concrete HTTP client backed by URLSession.
struct HTTPClient: HTTPClientProtocol {
    private let session: URLSession
    private let timeoutInterval: TimeInterval

    init(
        session: URLSession = .shared,
        timeoutInterval: TimeInterval = 30.0
    ) {
        self.session = session
        self.timeoutInterval = timeoutInterval
    }

    func get<T: Decodable>(
        _ url: URL,
        headers: [String: String],
        as type: T.Type
    ) async throws(NetworkError) -> T {
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = timeoutInterval

        for (key, value) in headers {
            request.setValue(
                value,
                forHTTPHeaderField: key
            )
        }

        let data: Data
        let response: URLResponse

        do {
            (data, response) = try await session.data(for: request)
        } catch {
            throw .general
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw .nonHTTP
        }

        guard httpResponse.statusCode == 200 else {
            throw .status(httpResponse.statusCode)
        }

        do {
            return try JSONDecoder().decode(
                T.self,
                from: data
            )
        } catch {
            throw .json
        }
    }
}
