//
//  HTTPMethod.swift
//  NetworkPackage
//
//  Created by Ramiro Lima Vale Neto on 03/07/25.
//


import Foundation
extension HTTPMethod: Sendable {}
// MARK: - HTTP Method
public enum HTTPMethod: String, CaseIterable {
    case GET = "GET"
    case POST = "POST"
    case PUT = "PUT"
    case DELETE = "DELETE"
    case PATCH = "PATCH"
    case HEAD = "HEAD"
    case OPTIONS = "OPTIONS"
}

