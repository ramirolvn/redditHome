//
//  MockNetwork.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import Foundation
@testable import Models
@testable import NetworkPackage

final class MockNetwork: NetworkManagerProtocol {
    enum Behavior {
        case success(RedditResponse)
        case failure(Error)
    }

    private let behavior: Behavior

    init(behavior: Behavior) {
        self.behavior = behavior
    }

    func request<T: Codable>(_ request: NetworkRequest, responseType: T.Type) async throws -> NetworkResponse<T> {
        switch behavior {
        case .success(let redditResponse):
            if T.self == RedditResponse.self, let typed = redditResponse as? T {
                return NetworkResponse(data: typed, statusCode: 200, headers: [:])
            }
            let data = try JSONEncoder().encode(redditResponse)
            let decoded = try JSONDecoder().decode(T.self, from: data)
            return NetworkResponse(data: decoded, statusCode: 200, headers: [:])

        case .failure(let error):
            throw error
        }
    }

    func requestData(_ request: NetworkRequest) async throws -> NetworkResponse<Data> {
        throw NSError(domain: "mock", code: -1)
    }

    func requestString(_ request: NetworkRequest) async throws -> NetworkResponse<String> {
        throw NSError(domain: "mock", code: -1)
    }

    func requestMock<T: Codable>(from file: String, responseType: T.Type, delay: TimeInterval) async throws -> NetworkResponse<T> {
        throw NSError(domain: "mock", code: -1)
    }
}
