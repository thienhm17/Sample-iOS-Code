//
//  GetPublicRepoUseCaseTests.swift
//  Github Explorer Tests
//
//  Created by Thien Huynh on 11/10/25.
//

import Testing
@testable import Github_Explorer
import Foundation

struct GetPublicRepoUseCaseTests {
    
    @Test func test_init_successful() async throws {
        let sut: GetPublicRepoUseCase? = createSUT()
        #expect(sut != nil)
    }
    
    @Test func test_fetchRepo_FailedServerError() async throws {
        let httpClientMock = HTTPClientMock()
        httpClientMock.expectedResult = .failure(APIError.invalidResponse)
        let sut = createSUT(with: httpClientMock)
        
        await #expect(throws: APIError.invalidResponse) {
            _ = try await sut.fetchRepos(sinceId: nil)
        }
        #expect(httpClientMock.requestedURL == "https://api.github.com/repositories")
    }
    @Test func test_fetchRepo_SuccessWithEmptyList() async throws {
        let httpClientMock = HTTPClientMock()
        let expectedRepos: [GithubRepo] = []
        httpClientMock.expectedResult = .success(expectedRepos)
        let sut = createSUT(with: httpClientMock)
        
        let repos = try await sut.fetchRepos(sinceId: nil)
        #expect(repos.isEmpty)
    }
    
    @Test func test_fetchRepo_SuccessWithNonEmptyList() async throws {
        let httpClientMock = HTTPClientMock()
        let dummyFactory = GitHubRepoDummyFactory()
        let repo1 = dummyFactory.createGitHubRepo(id: 1, name: "Repo1")
        let repo2 = dummyFactory.createGitHubRepo(id: 2, name: "Repo2")
        httpClientMock.expectedResult = .success([repo1, repo2])
        let sut = createSUT(with: httpClientMock)
        let repos = try await sut.fetchRepos(sinceId: nil)
        #expect(repos.count == 2)
        #expect(repos.map { $0.id } == [1, 2])
        #expect(httpClientMock.requestedURL == "https://api.github.com/repositories")
    }
    
    @Test func test_fetchRepo_SuccessWithSinceId_() async throws {
        let httpClientMock = HTTPClientMock()
        let dummyFactory = GitHubRepoDummyFactory()
        httpClientMock.expectedResult = .success([dummyFactory.createGitHubRepo(id: 10, name: "Repo10")])
        let sut = createSUT(with: httpClientMock)
        
        let repos = try await sut.fetchRepos(sinceId: 42)
        #expect(!repos.isEmpty)
        #expect(httpClientMock.requestedURL == "https://api.github.com/repositories?since=42")
    }
    
    @Test func test_fetchRepo_SuccessWithMultipleCalls() async throws {
        let httpClientMock = HTTPClientMock()
        let dummyFactory = GitHubRepoDummyFactory()
        httpClientMock.expectedResult = .success([dummyFactory.createGitHubRepo(id: 1, name: "A")])
        let sut = createSUT(with: httpClientMock)
        
        _ = try await sut.fetchRepos(sinceId: nil)
        #expect(httpClientMock.requestedURL == "https://api.github.com/repositories")
        
        _ = try await sut.fetchRepos(sinceId: 100)
        #expect(httpClientMock.requestedURL == "https://api.github.com/repositories?since=100")
        
        _ = try await sut.fetchRepos(sinceId: 200)
        #expect(httpClientMock.requestedURL == "https://api.github.com/repositories?since=200")
        #expect(httpClientMock.requestCount == 3)
    }
    
    @Test func test_getRepoDetail_FailedServerError() async throws {
        let httpClientMock = HTTPClientMock()
        httpClientMock.expectedResult = .failure(APIError.invalidResponse)
        let sut = createSUT(with: httpClientMock)
        let repoFullName = "owner/repoName"
        await #expect(throws: APIError.invalidResponse) {
            _ = try await sut.getRepoDetail(repoFullName)
        }
        #expect(httpClientMock.requestedURL == "https://api.github.com/repos/owner/repoName")
    }
    
    @Test func test_fetchRepo_SuccessWithData() async throws {
        let httpClientMock = HTTPClientMock()
        let dummyFactory = GitHubRepoDummyFactory()
        let repo = dummyFactory.createGitHubRepo(id: 1, name: "Repo1")
        httpClientMock.expectedResult = .success(repo)
        let sut = createSUT(with: httpClientMock)
        let repoFullName = "owner/repoName"
        let responseRepo = try await sut.getRepoDetail(repoFullName)
        #expect(responseRepo.id == 1)
        #expect(httpClientMock.requestedURL == "https://api.github.com/repos/owner/repoName")
    }
    
    @Test func test_searchRepo_FailedServerError() async throws {
        let httpClientMock = HTTPClientMock()
        httpClientMock.expectedResult = .failure(APIError.invalidResponse)
        let sut = createSUT(with: httpClientMock)
        let language = "swift"
        await #expect(throws: APIError.invalidResponse) {
            _ = try await sut.searchRepo(language: language)
        }
        #expect(httpClientMock.requestedURL == "https://api.github.com/search/repositories?q=language:swift")
    }
    
    @Test func test_searchRepo_SuccessWithData() async throws {
        let httpClientMock = HTTPClientMock()
        let dummyFactory = GitHubRepoDummyFactory()
        let repo = dummyFactory.createGitHubRepo(id: 1, name: "Repo1")
        let searchResponse = SearchRepoResponse(totalCount: 1, incompleteResults: false, items: [repo])
        httpClientMock.expectedResult = .success(searchResponse)
        let sut = createSUT(with: httpClientMock)
        let language = "swift"
        let responseRepo = try await sut.searchRepo(language: language)
        #expect(responseRepo.count == 1)
        #expect(responseRepo[0].id == 1)
        #expect(httpClientMock.requestedURL == "https://api.github.com/search/repositories?q=language:swift")
    }
}

extension GetPublicRepoUseCaseTests {
    private func createSUT(with httpClientMock: HTTPClientMock? = nil) -> GetPublicRepoUseCase {
        if let httpClientMock {
            AppContainer.sharedContainer.register(HTTPClientProtocol.self) {
                httpClientMock
            }
        }
        return GetPublicRepoUseCase()
    }
}

