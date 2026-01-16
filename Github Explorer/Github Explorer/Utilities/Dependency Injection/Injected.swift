//
//  Injected.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

@propertyWrapper
struct Injected<T> {
    private var cachedInstance: T?
    init() {}
    
    var wrappedValue: T {
        mutating get {
            if cachedInstance == nil {
                do {
                    cachedInstance = try AppContainer.sharedContainer.resolve() as T
                } catch {
                    fatalError("Dependency resolution failed: \(error) for \(T.self)")
                }
            }
            return cachedInstance!
        }
    }
}
