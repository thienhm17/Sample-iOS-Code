//
//  SearchRepoResponse.swift
//  Github Explorer
//
//  Created by Thien Huynh on 16/10/25.
//

import Foundation

struct SearchRepoResponse: Decodable {
    let totalCount: Int
    let incompleteResults: Bool
    let items: [GithubRepo]
    
    enum CodingKeys: String, CodingKey {
        case totalCount = "total_count"
        case incompleteResults = "incomplete_results"
        case items
    }
}
