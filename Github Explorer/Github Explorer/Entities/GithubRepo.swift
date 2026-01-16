//
//  GithubRepo.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

struct GithubRepo: Identifiable, Codable, Hashable {
    let id: Int
    let name, fullName: String
    let owner: Owner
    let description: String?
    let updatedAt: String?
    let stargazersCount, watchersCount: Int?
    let forksCount: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case fullName = "full_name"
        case owner
        case description
        case updatedAt = "updated_at"
        case stargazersCount = "stargazers_count"
        case watchersCount = "watchers_count"
        case forksCount = "forks_count"
    }
}

struct Owner: Identifiable, Codable, Hashable {
    let login: String
    let id: Int
    let avatarURL: String

    enum CodingKeys: String, CodingKey {
        case login, id
        case avatarURL = "avatar_url"
    }
}
