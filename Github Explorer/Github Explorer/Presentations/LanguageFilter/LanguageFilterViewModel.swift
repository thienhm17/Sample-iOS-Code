//
//  LanguageFilterViewModel.swift
//  Github Explorer
//
//  Created by Thien Huynh on 15/10/25.
//

import Foundation
import Combine

class LanguageFilterViewModel {
    @Published var searchText: String = ""
    @Published var languagesDisplayedList: [LanguageFilterDisplayItem] = []
    
    var updateFilter: ((Set<String>) -> Void)?
    
    private let languagesList = Language.list
    private var selectedLanguages: Set<String> = []
    private var cancellables: Set<AnyCancellable> = []
    
    init() {
        // observe search text and filter
        $searchText
            .debounce(for: .milliseconds(200), scheduler: RunLoop.main)
            .removeDuplicates()
            .map { $0.lowercased() }
            .sink { [weak self] text in
                guard let self else { return }
                if text.isEmpty {
                    self.languagesDisplayedList = self.languagesList.map(toDisplayItem)
                } else {
                    self.languagesDisplayedList = self.languagesList.filter {
                        $0.lowercased().contains(text.lowercased())
                    }.map(toDisplayItem)
                }
            }
            .store(in: &cancellables)
    }
    
    private func toDisplayItem(_ language: String) -> LanguageFilterDisplayItem {
        let isSeleted = selectedLanguages.contains(language.lowercased())
        return LanguageFilterDisplayItem(
            name: language,
            isSelected: isSeleted
        )
    }
    
    func didToggle(at index: Int) {
        guard index < languagesDisplayedList.count else { return }
        let language = languagesDisplayedList[index].name.lowercased()
        let newValue = !languagesDisplayedList[index].isSelected
        if newValue {
            selectedLanguages.insert(language)
        } else {
            selectedLanguages.remove(language)
        }
        languagesDisplayedList[index].isSelected = newValue
    }
    
    func returnFilter() {
        updateFilter?(selectedLanguages)
    }
}

nonisolated struct LanguageFilterDisplayItem: Hashable {
    let name: String
    var isSelected: Bool
}
