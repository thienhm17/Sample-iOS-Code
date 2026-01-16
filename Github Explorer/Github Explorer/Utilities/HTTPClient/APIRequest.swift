//
//  APIRequest.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

struct APIRequest {
    let method: HTTPMethod
    let url: String
    let path: String
    let headers: [String: String]
    let query: [String: String]
    
    init(
        method: HTTPMethod = .get,
        url: String = GitHubAPI.baseURL,
        path: String,
        headers: [String: String] = [:],
        query: [String: String] = [:]
    ) {
        self.method = method
        self.url = url
        self.path = path
        self.headers = headers
        self.query = query
    }
    
    func makeURLRequest() throws -> URLRequest {
        // build URL with domain url, path and query
        guard var urlComponents = URLComponents(string: url) else {
            throw APIError.invalidRequest
        }
        urlComponents.path = path
        if !query.isEmpty {
            urlComponents.queryItems = query.map {
                URLQueryItem(name: $0.key, value: $0.value)
            }
        }
        guard let finalURL = urlComponents.url else {
            throw APIError.invalidRequest
        }
        
        // build headers
        var requestHeaders = GitHubAPI.makeAuthenticatedHeader()
        headers.forEach {
            requestHeaders[$0.key] = $0.value
        }
        
        // make URLRequest
        var request = URLRequest(url: finalURL)
        request.httpMethod = method.rawValue
        request.allHTTPHeaderFields = requestHeaders
        
        return request
    }
}

extension APIRequest {
    enum HTTPMethod: String {
        case get = "GET"
        case post = "POST"
        case put = "PUT"
    }
}
