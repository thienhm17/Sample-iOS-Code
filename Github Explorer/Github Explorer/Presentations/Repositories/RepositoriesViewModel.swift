//
//  RepositoriesViewModel.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation
import Observation
import Combine

@Observable
class RepositoriesViewModel {
    var repositories: [GithubRepo] = []
    var errorMessage: String?
    var isLoading: Bool = false
    var showingFilter: Bool = false
    var searchText: String = ""
    var showNotWorkFeature: Bool = false
    
    @ObservationIgnored
    @Injected private var getPublicRepoUseCase: GetPublicRepoUseCaseProtocol
    
    @ObservationIgnored
    private var allRepositories: [GithubRepo] = []
    @ObservationIgnored
    private var filter = Set<String>()
    @ObservationIgnored
    private let searchSubject = PassthroughSubject<String, Never>()
    @ObservationIgnored
    private var cancellables: Set<AnyCancellable> = []
    @ObservationIgnored
    let lastDisplayedIdSubject = PassthroughSubject<Int, Never>()
    private var isSearching: Bool {
        return repositories.count == allRepositories.count
    }
    
    init() {
        // setup observe searchSubject
        searchSubject
            .debounce(for: .seconds(1), scheduler: RunLoop.main)
            .removeDuplicates()
            .map { $0.lowercased() }
            .sink { [weak self] query in
                print("Searching: \(query.isEmpty ? "{empty}" : query)")
                guard let self else { return }
                if query.isEmpty {
                    self.repositories = self.allRepositories
                } else {
                    Task {
                        await self.search(by: query)
                    }
                }
            }
            .store(in: &cancellables)
        
        lastDisplayedIdSubject
            .filter { [weak self] _ in self?.isSearching ?? false }
            .sink { [weak self] id in
                guard let self else { return }
                if id == self.repositories.last?.id {
                    Task {
                        await self.getPublicRepo(since: id)
                    }
                }
            }
            .store(in: &cancellables)
    }
    
    func onSearchTextChanged(_ text: String) {
        searchSubject.send(text)
    }
    
    func getPublicRepo(since id: Int? = nil) async {
        errorMessage = nil
        defer { isLoading = false }
        isLoading = true
        do {
            allRepositories += try await getPublicRepoUseCase.fetchRepos(sinceId: id)
            if allRepositories.isEmpty {
                errorMessage = "No public repositories were found"
            }
            repositories = allRepositories
        } catch {
            errorMessage = "Failed to fetch repositories"
        }
    }
    
    func refresh() async {
        errorMessage = nil
        searchText = ""
        allRepositories = []
        await getPublicRepo()
    }
    
    func shouldTriggerLoadMore(for id: Int) {
        
    }
    
    private func search(by language: String) async {
        errorMessage = nil
        guard !language.isEmpty else { return }
        defer { isLoading = false }
        isLoading = true
        do {
            repositories = try await getPublicRepoUseCase.searchRepo(language: language)
        } catch let APIError.httpError(statusCode, _) where statusCode == 422 {
            errorMessage = "No public \(language) repositories were found"
        } catch {
            errorMessage = "Failed to fetch repositories"
        }
    }
    
    // MARK - LanguageFilter cooperating
    func apply(_ filter: Set<String>) {
        self.filter = filter
//        if filter.isEmpty {
//            repositories = allRepositories
//        } else {
//            repositories = allRepositories.filter { repo in
//                filter.contains(repo.language?.lowercased() ?? "")
//            }
//        }
        showNotWorkFeature = true
    }
}
