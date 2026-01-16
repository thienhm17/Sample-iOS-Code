//
//  GetPublicRepoUseCase.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

protocol GetPublicRepoUseCaseProtocol {
    func fetchRepos(sinceId: Int?) async throws -> [GithubRepo]
    func getRepoDetail(_ repoFullName: String) async throws -> GithubRepo
    func searchRepo(language: String) async throws -> [GithubRepo]
}

final class GetPublicRepoUseCase: GetPublicRepoUseCaseProtocol {
    @Injected private var httpClient: HTTPClientProtocol
    
    func fetchRepos(sinceId: Int?) async throws -> [GithubRepo] {
        let request: APIRequest
        if let sinceId {
            request = APIRequest(
                path: "/repositories",
                query: ["since": "\(sinceId)"]
            )
        } else {
            request = APIRequest(
                path: "/repositories"
            )
        }

        return try await httpClient.load(request: request)
    }
    
    func getRepoDetail(_ repoFullName: String) async throws -> GithubRepo {
        let request = APIRequest(
            path: "/repos/\(repoFullName)"
        )
        
        return try await httpClient.load(request: request)
    }
    
    func searchRepo(language: String) async throws -> [GithubRepo] {
        let request = APIRequest(
            path: "/search/repositories",
            query: ["q": "language:\(language)"],
        )
        let response: SearchRepoResponse = try await httpClient.load(request: request)
        return response.items
    }
}
