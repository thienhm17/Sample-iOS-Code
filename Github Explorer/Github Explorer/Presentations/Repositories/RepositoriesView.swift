//
//  RepositoriesView.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import SwiftUI
import Combine

struct RepositoriesView: View {
    @State private var viewModel = RepositoriesViewModel()
    
    var body: some View {
        ScrollView {
            if let message = viewModel.errorMessage {
                errorView(message: message)
            } else {
                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 12),
                        GridItem(.flexible())
                    ],
                    spacing: 12
                ) {
                    ForEach(viewModel.repositories, id: \.id) { repo in
                        RepositoryCardView(repo: repo)
                            .onAppear {
                                viewModel.lastDisplayedIdSubject.send(repo.id)
                            }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Github Repositories")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.showingFilter = true
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .scaledToFit()
                }
            }
        }
        .searchable(
            text: $viewModel.searchText,
            placement: .navigationBarDrawer(displayMode: .automatic),
            prompt: "Search by language"
        )
        .onChange(of: viewModel.searchText) { _, newText in
            viewModel.onSearchTextChanged(newText)
        }
        .task {
            await viewModel.getPublicRepo()
        }
        .refreshable {
            await viewModel.refresh()
        }
        .overlay {
            viewModel.isLoading ? LoadingView() : nil
        }
        .sheet(isPresented: $viewModel.showingFilter) {
            LanguageFilterViewWrapper(
                updateFilter: { filter in
                    viewModel.apply(filter)
                }
            )
            .interactiveDismissDisabled(true)
        }
        .alert("Hello!", isPresented: $viewModel.showNotWorkFeature) {
            Button("OK") {}
        } message: {
            Text("This feature doesn’t work. I just want to demo presenting a UIKit view in SwiftUI.")
        }
    }
    
    private func errorView(message: String) -> some View {
        VStack {
            ContentUnavailableView(
                "",
                systemImage: "exclamationmark.triangle",
                description: Text(message)
                    .font(.title3)
                    .foregroundStyle(.primary.opacity(0.6))
            )
        }
        .frame(maxWidth: .infinity, minHeight: UIScreen.main.bounds.height * 0.75)
        .frame(alignment: .center)
    }
}

#Preview {
    class RepositoriesViewModelMock: RepositoriesViewModel {
        override func getPublicRepo(since id: Int?) async {}
    }
    let mockVM = RepositoriesViewModelMock()
    let dummyFactory = GitHubRepoDummyFactory()
    mockVM.repositories = [
        dummyFactory.createGitHubRepo(id: 1, name: "Repo 1"),
        dummyFactory.createGitHubRepo(id: 2, name: "Repo 2"),
        dummyFactory.createGitHubRepo(id: 3, name: "Repo 3"),
        dummyFactory.createGitHubRepo(id: 4, name: "Repo 4")
    ]
    return RepositoriesView()
        .environment(Router())
}
