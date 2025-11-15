//
//  NetworkRequest.swift
//  NetworkPackage
//
//  Created by Ramiro Lima Vale Neto on 04/07/25.
//

import Foundation
extension NetworkRequest: @unchecked Sendable {}

// MARK: - Network Request
public struct NetworkRequest {
    let url: String
    let method: HTTPMethod
    let headers: [String: String]
    let body: Data?
    let timeoutInterval: TimeInterval
    
    public init(
        url: String,
        method: HTTPMethod = .GET,
        headers: [String: String] = [:],
        body: Data? = nil,
        timeoutInterval: TimeInterval = 30.0
    ) {
        self.url = url
        self.method = method
        self.headers = headers
        self.body = body
        self.timeoutInterval = timeoutInterval
    }
}

