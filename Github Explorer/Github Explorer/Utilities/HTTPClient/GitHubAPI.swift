//
//  GitHubAPI.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

enum GitHubAPI {
    static let baseURL = "https://api.github.com"
    static let token = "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"
    
    static func makeAuthenticatedHeader() -> [String: String] {
        ["Accept": "application/vnd.github+json",
         "Authorization": "Bearer \(token)"]
    }
}
