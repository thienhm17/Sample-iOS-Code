//
//  HTTPClient.swift
//  Github Explorer
//
//  Created by Thien Huynh on 10/10/25.
//

import Foundation

protocol HTTPClientProtocol {
    func load<T: Decodable>(request: APIRequest) async throws -> T
}

final class HTTPClient: HTTPClientProtocol {
    let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func load<T>(request: APIRequest) async throws -> T where T : Decodable {
        // build URLRequest
        let urlRequest = try request.makeURLRequest()
        print("----------------")
        print("[HTTP] Request: \(urlRequest.url?.absoluteString ?? "")")
        // perform network request
        let (data, response) = try await session.data(for: urlRequest)
        
        // validate response
        guard let httpResponse = response as? HTTPURLResponse else {
            print("[HTTP] Response: Error - invalidResponse")
            throw APIError.invalidResponse
        }
        
        guard (200..<300).contains(httpResponse.statusCode) else {
            print("[HTTP] Response: Error - code \(httpResponse.statusCode)")
            throw APIError.httpError(statusCode: httpResponse.statusCode, data: data)
        }
        
        // decode data
        do {
            let decoder = JSONDecoder()
            let decoded = try decoder.decode(T.self, from: data)
            print("[HTTP] Response: Success")
            return decoded
        } catch {
            print("[HTTP] Response: Error - decodingFailed")
            throw APIError.decodingFailed(error)
        }
    }
}
