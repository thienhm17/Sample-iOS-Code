//
//  APIError.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

enum APIError: LocalizedError, Equatable {
    case invalidRequest
    case invalidResponse
    case httpError(statusCode: Int, data: Data)
    case decodingFailed(Error)
    
    var description: String {
        switch self {
        case .invalidRequest:
            return "Invalid request"
        case .invalidResponse:
            return "Invalid response"
        case .httpError(statusCode: let code, data: _):
            return "HTTP error with status code: \(code)"
        case .decodingFailed(let error):
            return "Decoding failed with error: \(error)"
        }
    }
    
    static nonisolated func == (lhs: APIError, rhs: APIError) -> Bool {
        switch (lhs, rhs) {
        case (.invalidRequest, .invalidRequest):
            return true
        case (.invalidResponse, .invalidResponse):
            return true
        case (.httpError(statusCode: let code1, data: _), .httpError(statusCode: let code2, data: _)):
            return code1 == code2
        case (.decodingFailed(_), .decodingFailed(_)):
            return true
        default:
            return false
        }
    }
}
