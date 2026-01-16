//
//  Router.swift
//  Github Explorer
//
//  Created by Thien Huynh on 12/10/25.
//

import Observation

@Observable
final class Router {
    var path: [AppRoute] = []
    
    func push(_ route: AppRoute) {
        path.append(route)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path = []
    }
}

enum AppRoute: Hashable {
    case listRepositories
    case repository(GithubRepo)
}
