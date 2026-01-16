//
//  LanguageFilterViewRepresentable.swift
//  Github Explorer
//
//  Created by Thien Huynh on 15/10/25.
//

import SwiftUI

struct LanguageFilterViewWrapper: UIViewControllerRepresentable {
    
    var updateFilter: ((Set<String>) -> Void)?
    
    func makeUIViewController(context: Context) -> UINavigationController {
        let viewModel = LanguageFilterViewModel()
        viewModel.updateFilter = updateFilter
        let vc = LanguageFilterViewController(viewModel: viewModel)
        return UINavigationController(rootViewController: vc)
    }
    
    func updateUIViewController(
        _ uiViewController: UINavigationController,
        context: Context
    ) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator {}
}
