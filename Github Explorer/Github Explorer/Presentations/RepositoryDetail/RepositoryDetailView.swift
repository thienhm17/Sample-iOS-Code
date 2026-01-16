//
//  RepositoryDetailView.swift
//  Github Explorer
//
//  Created by Thien Huynh on 12/10/25.
//

import SwiftUI

struct RepositoryDetailView: View {
    var viewModel: RepositoryDetailViewModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                // Owner
                RepoOwnerView(
                    name: viewModel.owner.name,
                    avatarUrl: viewModel.owner.avatarURL
                )
                // Repo name
                Text(viewModel.repoName)
                    .font(.headline)
                    .foregroundStyle(.primary)
                // Description
                Text(viewModel.repoDescription)
                    .font(.subheadline)
                    .foregroundStyle(.primary.opacity(0.7))
                    .lineLimit(4)
                    .truncationMode(.tail)
                Spacer(minLength: 0)
                // Statistics
                RepositoryStatsView(
                    lastUpdate: viewModel.lastUpdate,
                    stats: viewModel.stats
                )
            }
            .padding()
        }
        .navigationTitle(viewModel.repoName)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.getRepoDetail()
        }
        .overlay {
            viewModel.isLoading ? LoadingView() : nil
        }
    }
}

#Preview {
    let repo = GitHubRepoDummyFactory()
        .createGitHubRepo(id: 1, name: "Sample Repo")
    let viewModel = RepositoryDetailViewModel(repository: repo)
    NavigationStack {
        RepositoryDetailView(viewModel: viewModel)
    }
}
