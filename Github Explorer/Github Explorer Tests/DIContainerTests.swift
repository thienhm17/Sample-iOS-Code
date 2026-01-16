//
//  DIContainerTests.swift
//  Github Explorer Tests
//
//  Created by Thien Huynh on 11/10/25.
//

import Testing
@testable import Github_Explorer

struct DIContainerTests {

    private func createSUT() -> DIContainer {
        return DIContainer()
    }
    
    @Test func test_resolveFailedATypeHasNotBeenRegistered() {
        let sut = createSUT()
        
        #expect(throws: DIContainerError.noRegisterFound) {
            let _: Int = try sut.resolve()
        }
    }
    
    @Test func test_resolveSuccessfulARegistedType() throws {
        let sut = createSUT()
        sut.register(Int.self) { 1 }
        
        let result: Int = try sut.resolve()
        #expect(result == 1)
    }
    
    @Test func test_registeringTwiceWillOverrideThePreviousOne() throws {
        let sut = createSUT()
        sut.register(String.self) { "1" }
        sut.register(String.self) { "2" }
        
        let result: String = try sut.resolve()
        #expect(result == "2")
    }
}
