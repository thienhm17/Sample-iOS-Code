//
//  RepositoryDetailViewModel.swift
//  Github Explorer
//
//  Created by Thien Huynh on 14/10/25.
//

import Foundation
import Observation

@Observable
class RepositoryDetailViewModel {
    private var repository: GithubRepo
    var isLoading: Bool = false
    let repoName: String
    
    @ObservationIgnored
    @Injected private var getPublicRepoUseCase: GetPublicRepoUseCaseProtocol
    
    init(repository: GithubRepo) {
        self.repository = repository
        self.repoName = repository.name
    }
    
    var owner: (name: String, avatarURL: String) {
        (repository.owner.login, repository.owner.avatarURL)
    }
    
    var repoDescription: String {
        repository.description ?? ""
    }
    
    var lastUpdate: String {
        return Date.date(from: repository.updatedAt)?
            .formatTimeAgo() ?? "Unknown"
    }
    
    var stats: (stars: Int, watching: Int, forks: Int) {
        return (repository.stargazersCount ?? 0,
                repository.watchersCount ?? 0,
                repository.forksCount ?? 0)
    }
    
    func getRepoDetail() async {
        guard repository.updatedAt == nil else { return }
        
        defer { isLoading = false }
        isLoading = true
        if let fullRepoDetail = try? await getPublicRepoUseCase
            .getRepoDetail(repository.fullName) {
            repository = fullRepoDetail
        }
    }
}
