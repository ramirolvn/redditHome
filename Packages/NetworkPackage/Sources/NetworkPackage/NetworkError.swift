//
//  NetworkError.swift
//  NetworkPackage
//
//  Created by Ramiro Lima Vale Neto on 04/07/25.
//
import Foundation
extension NetworkError: Sendable {}
// MARK: - Network Errors
public enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError(String)
    case encodingError(String)
    case serverError(Int, String)
    case networkError(String)
    case timeout
    case unauthorized
    case forbidden
    case notFound
    case custom(Int, String)
    
    public var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError(let message):
            return "Decoded error: \(message)"
        case .encodingError(let message):
            return "Coded errorr: \(message)"
        case .serverError(let code, let message):
            return "Server error: (\(code)): \(message)"
        case .networkError(let message):
            return "NetworkError: \(message)"
        case .timeout:
            return "Timeout error"
        case .unauthorized:
            return "Not Authorized"
        case .forbidden:
            return "Access Denied"
        case .notFound:
            return "Not found"
        case .custom(let code, let message):
            return "Error \(code): \(message)"
        }
    }
    
    public var code: Int {
        switch self {
        case .invalidURL:
            return -1001
        case .noData:
            return -1002
        case .decodingError:
            return -1003
        case .encodingError:
            return -1004
        case .serverError(let code, _):
            return code
        case .networkError:
            return -1005
        case .timeout:
            return -1006
        case .unauthorized:
            return 401
        case .forbidden:
            return 403
        case .notFound:
            return 404
        case .custom(let code, _):
            return code
        }
    }
}

