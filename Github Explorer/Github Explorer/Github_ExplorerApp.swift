//
//  Github_ExplorerApp.swift
//  Github Explorer
//
//  Created by Thien Huynh on 10/10/25.
//

import SwiftUI

@main
struct Github_ExplorerApp: App {
    @State private var router = Router()
    
    init() {
        AppContainer.setupDependencies()
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                RepositoriesView()
                    .navigationDestination(for: AppRoute.self) { route in
                        switch route {
                        case .listRepositories:
                            RepositoriesView()
                        case .repository(let repo):
                            RepositoryDetailView(
                                viewModel: RepositoryDetailViewModel(repository: repo)
                            )
                        }
                    }
            }
            .environment(router)
        }
    }
}
