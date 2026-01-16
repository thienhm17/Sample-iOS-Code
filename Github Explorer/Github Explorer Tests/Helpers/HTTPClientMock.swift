//
//  HTTPClientMock.swift
//  Github Explorer Tests
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation
@testable import Github_Explorer

class HTTPClientMock: HTTPClientProtocol {
    var expectedResult: Result<Any, Error>?
    var requestedURL: String?
    var requestCount: Int = 0
    
    func load<T>(request: APIRequest) async throws -> T where T : Decodable {
        // capture request
        let urlRequest = try request.makeURLRequest()
        requestedURL = urlRequest.url?.absoluteString
        requestCount += 1
        // return expected result
        switch expectedResult! {
        case .success(let value):
            return value as! T
        case .failure(let error):
            throw error
        }
    }
}
