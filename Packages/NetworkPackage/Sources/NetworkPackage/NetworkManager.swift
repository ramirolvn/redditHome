//
//  NetworkManager.swift
//  NetworkPackage
//
//  Created by Ramiro Lima Vale Neto on 04/07/25.
//

// NetworkManager.swift

import Foundation
extension NetworkManager: @unchecked Sendable {}
// MARK: - Network Manager Implementation
public class NetworkManager: NetworkManagerProtocol {
    
    private let session: URLSession
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder
    
    public init(
        session: URLSession = .shared,
        decoder: JSONDecoder = JSONDecoder(),
        encoder: JSONEncoder = JSONEncoder()
    ) {
        self.session = session
        self.decoder = decoder
        self.encoder = encoder
        
        self.decoder.dateDecodingStrategy = .iso8601
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
        self.encoder.dateEncodingStrategy = .iso8601
        self.encoder.keyEncodingStrategy = .convertToSnakeCase
    }
    
    // MARK: - Request with Codable Response
    public func request<T: Codable>(_ request: NetworkRequest, responseType: T.Type) async throws -> NetworkResponse<T> {
        let urlRequest = try buildURLRequest(from: request)
        
        let (data, response) = try await performDataRequest(with: urlRequest)
        let httpResponse = try validateResponse(response)
        
        let decodedData = try decoder.decode(T.self, from: data)
        let headers = extractHeaders(from: httpResponse)
        
        return NetworkResponse(
            data: decodedData,
            statusCode: httpResponse.statusCode,
            headers: headers
        )
    }
    
    // MARK: - Request with Data Response
    public func requestData(_ request: NetworkRequest) async throws -> NetworkResponse<Data> {
        let urlRequest = try buildURLRequest(from: request)
        let (data, response) = try await performDataRequest(with: urlRequest)
        let httpResponse = try validateResponse(response)
        let headers = extractHeaders(from: httpResponse)
        
        return NetworkResponse(
            data: data,
            statusCode: httpResponse.statusCode,
            headers: headers
        )
    }
    
    // MARK: - Request with String Response
    public func requestString(_ request: NetworkRequest) async throws -> NetworkResponse<String> {
        let dataResponse = try await requestData(request)
        
        guard let string = String(data: dataResponse.data, encoding: .utf8) else {
            throw NetworkError.decodingError("Não foi possível converter Data para String")
        }
        
        return NetworkResponse(
            data: string,
            statusCode: dataResponse.statusCode,
            headers: dataResponse.headers
        )
    }
    
    // MARK: - Request Mocked from JSON File
    public func requestMock<T: Codable>(
        from file: String,
        responseType: T.Type,
        delay: TimeInterval = 0.5
    ) async throws -> NetworkResponse<T> {
        try await compatibilitySleep(seconds: delay)
        
        guard let url = Bundle.main.url(forResource: file, withExtension: "json") else {
            throw NetworkError.invalidURL
        }
        
        let data = try Data(contentsOf: url)
        let decoded = try decoder.decode(T.self, from: data)
    
        
        return NetworkResponse(
            data: decoded,
            statusCode: 200,
            headers: [:]
        )
    }
    
    // MARK: - Helper Methods
    private func buildURLRequest(from request: NetworkRequest) throws -> URLRequest {
        guard let url = URL(string: request.url) else {
            throw NetworkError.invalidURL
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.timeoutInterval = request.timeoutInterval
        
        for (key, value) in request.headers {
            urlRequest.setValue(value, forHTTPHeaderField: key)
        }
        
        if let body = request.body {
            urlRequest.httpBody = body
        }
        
        return urlRequest
    }
    
    private func validateResponse(_ response: URLResponse) throws -> HTTPURLResponse {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.networkError("Resposta inválida")
        }
        
        switch httpResponse.statusCode {
        case 200...299: return httpResponse
        case 401: throw NetworkError.unauthorized
        case 403: throw NetworkError.forbidden
        case 404: throw NetworkError.notFound
        case 408: throw NetworkError.timeout
        case 400...499: throw NetworkError.custom(httpResponse.statusCode, "Erro do cliente")
        case 500...599: throw NetworkError.serverError(httpResponse.statusCode, "Erro do servidor")
        default: throw NetworkError.custom(httpResponse.statusCode, "Erro desconhecido")
        }
    }
    
    private func extractHeaders(from response: HTTPURLResponse) -> [String: String] {
        var headers: [String: String] = [:]
        for (key, value) in response.allHeaderFields {
            if let stringKey = key as? String, let stringValue = value as? String {
                headers[stringKey] = stringValue
            }
        }
        return headers
    }
    
    private func performDataRequest(with urlRequest: URLRequest) async throws -> (Data, URLResponse) {
        if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *) {
            return try await session.data(for: urlRequest)
        } else {
            throw NetworkError.custom(0, "Async/await não está disponível em versões anteriores ao iOS 13")
        }
    }
    
    public func compatibilitySleep(seconds: TimeInterval) async throws {
        if #available(macOS 13.0, iOS 16.0, tvOS 16.0, watchOS 9.0, *) {
            try? await Task.sleep(for: .seconds(seconds))
        } else if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *) {
            try? await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
        } else {
            throw NetworkError.custom(0, "Async/await não está disponível em versões anteriores ao iOS 13")
        }
    }
}

// MARK: - Network Manager Extensions
public extension NetworkManager {
    
    // MARK: - Convenience Methods for Codable
    func get<T: Codable>(
        url: String,
        headers: [String: String] = [:],
        responseType: T.Type
    ) async throws -> NetworkResponse<T> {
        let request = NetworkRequest(url: url, method: .GET, headers: headers)
        return try await self.request(request, responseType: responseType)
    }
    
    func post<T: Codable, U: Codable>(
        url: String,
        body: U,
        headers: [String: String] = [:],
        responseType: T.Type
    ) async throws -> NetworkResponse<T> {
        var requestHeaders = headers
        requestHeaders["Content-Type"] = "application/json"
        
        let bodyData = try encoder.encode(body)
        let request = NetworkRequest(
            url: url,
            method: .POST,
            headers: requestHeaders,
            body: bodyData
        )
        return try await self.request(request, responseType: responseType)
    }
    
    func put<T: Codable, U: Codable>(
        url: String,
        body: U,
        headers: [String: String] = [:],
        responseType: T.Type
    ) async throws -> NetworkResponse<T> {
        var requestHeaders = headers
        requestHeaders["Content-Type"] = "application/json"
        
        let bodyData = try encoder.encode(body)
        let request = NetworkRequest(
            url: url,
            method: .PUT,
            headers: requestHeaders,
            body: bodyData
        )
        return try await self.request(request, responseType: responseType)
    }
    
    func delete<T: Codable>(
        url: String,
        headers: [String: String] = [:],
        responseType: T.Type
    ) async throws -> NetworkResponse<T> {
        let request = NetworkRequest(url: url, method: .DELETE, headers: headers)
        return try await self.request(request, responseType: responseType)
    }
    
    // MARK: - Convenience Methods for Data
    func getData(
        url: String,
        headers: [String: String] = [:]
    ) async throws -> NetworkResponse<Data> {
        let request = NetworkRequest(url: url, method: .GET, headers: headers)
        return try await requestData(request)
    }
    
    func postData<U: Codable>(
        url: String,
        body: U,
        headers: [String: String] = [:]
    ) async throws -> NetworkResponse<Data> {
        var requestHeaders = headers
        requestHeaders["Content-Type"] = "application/json"
        
        let bodyData = try encoder.encode(body)
        let request = NetworkRequest(
            url: url,
            method: .POST,
            headers: requestHeaders,
            body: bodyData
        )
        return try await requestData(request)
    }
    
    // MARK: - Upload Methods
    func uploadFile(
        url: String,
        fileData: Data,
        fileName: String,
        mimeType: String,
        headers: [String: String] = [:]
    ) async throws -> NetworkResponse<Data> {
        let boundary = UUID().uuidString
        let body = createMultipartBody(
            fileData: fileData,
            fileName: fileName,
            mimeType: mimeType,
            boundary: boundary
        )
        
        var requestHeaders = headers
        requestHeaders["Content-Type"] = "multipart/form-data; boundary=\(boundary)"
        
        let request = NetworkRequest(
            url: url,
            method: .POST,
            headers: requestHeaders,
            body: body
        )
        
        return try await requestData(request)
    }
    
    private func createMultipartBody(
        fileData: Data,
        fileName: String,
        mimeType: String,
        boundary: String
    ) -> Data {
        var body = Data()
        
    
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(fileName)\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: \(mimeType)\r\n\r\n".data(using: .utf8)!)
        body.append(fileData)
        body.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)
        
        return body
    }
}

// MARK: - Versão Corrigida do createMultipartBody
public extension NetworkManager {
    
    private func createMultipartBodySafe(
        fileData: Data,
        fileName: String,
        mimeType: String,
        boundary: String
    ) throws -> Data {
        var body = Data()
        
        guard let boundaryData = "--\(boundary)\r\n".data(using: .utf8),
              let dispositionData = "Content-Disposition: form-data; name=\"file\"; filename=\"\(fileName)\"\r\n".data(using: .utf8),
              let contentTypeData = "Content-Type: \(mimeType)\r\n\r\n".data(using: .utf8),
              let endBoundaryData = "\r\n--\(boundary)--\r\n".data(using: .utf8) else {
            throw NetworkError.custom(0, "Erro ao criar multipart body")
        }
        
        body.append(boundaryData)
        body.append(dispositionData)
        body.append(contentTypeData)
        body.append(fileData)
        body.append(endBoundaryData)
        
        return body
    }
    

    func uploadFileSafe(
        url: String,
        fileData: Data,
        fileName: String,
        mimeType: String,
        headers: [String: String] = [:]
    ) async throws -> NetworkResponse<Data> {
        let boundary = UUID().uuidString
        let body = try createMultipartBodySafe(
            fileData: fileData,
            fileName: fileName,
            mimeType: mimeType,
            boundary: boundary
        )
        
        var requestHeaders = headers
        requestHeaders["Content-Type"] = "multipart/form-data; boundary=\(boundary)"
        
        let request = NetworkRequest(
            url: url,
            method: .POST,
            headers: requestHeaders,
            body: body
        )
        
        return try await requestData(request)
    }
}
