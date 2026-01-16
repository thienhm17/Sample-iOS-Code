//
//  RepositoryCardView.swift
//  Github Explorer
//
//  Created by Thien Huynh on 12/10/25.
//

import SwiftUI

struct RepositoryCardView: View {
    
    @Environment(Router.self) private var router: Router
    
    let repo: GithubRepo
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Owner
            RepoOwnerView(
                name: repo.owner.login,
                avatarUrl: repo.owner.avatarURL
            )
            // Repo name
            Text(repo.name)
                .font(.headline)
                .foregroundStyle(.primary)
            // Description
            Text(repo.description ?? "")
                .font(.subheadline)
                .foregroundStyle(.primary.opacity(0.7))
                .lineLimit(4)
                .truncationMode(.tail)
            Spacer(minLength: 0)
        }
        .padding()
        .frame(height: 200)
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
        .onTapGesture {
            router.push(AppRoute.repository(repo))
        }
    }
}

#Preview {
    let repo = GitHubRepoDummyFactory()
        .createGitHubRepo(id: 1, name: "Sample Repo")
    RepositoryCardView(repo: repo)
        .environment(Router())
}
