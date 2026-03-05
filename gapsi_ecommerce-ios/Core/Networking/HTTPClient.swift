//
//  HTTPClient.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation
import OSLog

private let networkLogger = Logger(
    subsystem: Bundle.main.bundleIdentifier ?? "com.gapsi_ecommerce",
    category: "network"
)

/// A lightweight, async/await-based HTTP client responsible for performing network requests
/// and decoding JSON responses into strongly-typed models.
///
/// HTTPClient provides a simple interface for executing HTTP GET requests using URLSession,
/// applying configurable timeouts and custom headers, logging request/response details,
/// validating HTTP status codes, and decoding the response body with JSONDecoder.
///
/// Usage:
/// - Initialize with an optional URLSession (defaults to `.shared`) and timeout interval.
/// - Call `get(_:headers:)` with the desired endpoint URL and headers to receive a Decodable type.
///
/// Features:
/// - Uses Swift Concurrency for clear, structured asynchronous code.
/// - Injects request headers and applies a configurable timeout per request.
/// - Logs network activity via OSLog for debugging and observability.
/// - Validates that responses are HTTP responses and checks for successful status codes (200).
/// - Maps common failure scenarios to a domain-specific `NetworkError`.
/// - Decodes JSON payloads into the requested Decodable type.
///
/// Thread Safety:
/// - Value type with immutable configuration; safe to use across tasks as long as the provided
///   URLSession is used in a thread-safe manner (URLSession is generally safe for concurrent use).
///
/// Error Handling:
/// - Throws `NetworkError.general` for transport-layer failures (e.g., connectivity).
/// - Throws `NetworkError.nonHTTP` if the response is not an HTTPURLResponse.
/// - Throws `NetworkError.status(code)` for non-200 status codes.
/// - Throws `NetworkError.json` if JSON decoding fails.
///
/// Parameters on initialization:
/// - session: The URLSession used to perform requests. Defaults to `.shared`.
/// - timeoutInterval: The per-request timeout in seconds. Defaults to 30 seconds.
///
/// Example:
/// ```swift
/// let client = HTTPClient()
/// let url = URL(string: "https://api.example.com/items")!
/// let items: [Item] = try await client.get(url, headers: ["Accept": "application/json"])
/// ```
///
/// - Note: This client currently supports HTTP GET. Extend similarly for POST/PUT/DELETE if needed.
/// - SeeAlso: `HTTPClientProtocol`, `NetworkError`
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
        headers: [String: String]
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
        
        networkLogger.debug(
            "Request URL: \(request.url?.absoluteString ?? "Unknown URL", privacy: .public)"
        )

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
        
        networkLogger.debug("Response StatusCode: \(httpResponse.statusCode)")

        guard httpResponse.statusCode == 200 else {
            networkLogger.error("Response error: \(httpResponse.statusCode)")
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
