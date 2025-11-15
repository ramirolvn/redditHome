//
//  NetworkManagerProtocol.swift
//  NetworkPackage
//
//  Created by Ramiro Lima Vale Neto on 04/07/25.
//

import Foundation

// MARK: - Network Manager Protocol
public protocol NetworkManagerProtocol: Sendable {
    func request<T: Codable>(_ request: NetworkRequest, responseType: T.Type) async throws -> NetworkResponse<T>
    func requestData(_ request: NetworkRequest) async throws -> NetworkResponse<Data>
    func requestString(_ request: NetworkRequest) async throws -> NetworkResponse<String>
    func requestMock<T: Codable>(from file: String,  responseType: T.Type, delay: TimeInterval) async throws -> NetworkResponse<T>
}

