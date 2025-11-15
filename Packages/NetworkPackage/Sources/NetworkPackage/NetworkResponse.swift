//
//  NetworkResponse.swift
//  NetworkPackage
//
//  Created by Ramiro Lima Vale Neto on 04/07/25.
//

extension NetworkResponse: @unchecked Sendable {}

// MARK: - Network Response
public struct NetworkResponse<T> {
    public let data: T
    public let statusCode: Int
    public let headers: [String: String]
    
    public init(data: T, statusCode: Int, headers: [String: String]) {
        self.data = data
        self.statusCode = statusCode
        self.headers = headers
    }
}

