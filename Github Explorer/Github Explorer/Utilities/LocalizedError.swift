//
//  LocalizedError.swift
//  Github Explorer
//
//  Created by Thien Huynh on 11/10/25.
//

import Foundation

protocol LocalizedError: Error, Sendable {
    var description: String { get }
}
