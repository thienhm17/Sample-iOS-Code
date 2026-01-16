//
//  DIContainer.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

protocol DIContainerProtocol {
    func register<T>(_ type: T.Type, _ factory: @escaping () -> T)
    func resolve<T>() throws -> T
}

final class DIContainer: DIContainerProtocol {
    typealias Factory = () -> Any
    private var factories: [ObjectIdentifier: Factory] = [:]
    
    func register<T>(_ type: T.Type, _ factory: @escaping () -> T) {
        let key = ObjectIdentifier(type)
        factories[key] = factory
    }
    
    func resolve<T>() throws -> T {
        let key = ObjectIdentifier(T.self)
        guard let factory = factories[key],
              let instance = factory() as? T else {
            throw DIContainerError.noRegisterFound
        }
        return instance
    }
}

enum DIContainerError: LocalizedError, Equatable {
    case noRegisterFound
    
    var description: String {
        return "No registered factory method found in container"
    }
    
    static nonisolated func == (lhs: DIContainerError, rhs: DIContainerError) -> Bool {
        switch (lhs, rhs) {
        case (.noRegisterFound, .noRegisterFound):
            return true
        }
    }
}
