//
//  AppContainer.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

enum AppContainer {
    static let sharedContainer: DIContainerProtocol = DIContainer()
    
    static func setupDependencies() {
        sharedContainer.register(HTTPClientProtocol.self) {
            HTTPClient()
        }
        sharedContainer.register(GetPublicRepoUseCaseProtocol.self) {
            GetPublicRepoUseCase()
        }
    }
}
