//
//  LanguageFilterViewController.swift
//  Github Explorer
//
//  Created by Thien Huynh on 15/10/25.
//

import UIKit
import Combine

class LanguageFilterViewController: UIViewController {
    
    let viewModel: LanguageFilterViewModel
    
    init(viewModel: LanguageFilterViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: Private Properties
    private var dataSource: UITableViewDiffableDataSource<Int, LanguageFilterDisplayItem>!
    private var cancellables = Set<AnyCancellable>()

    // MARK: UI Components
    private let searchController = UISearchController(
        searchResultsController: nil
    )
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.delegate = self
        return tableView
    }()
    
    // MARK: UIViewController Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        setupUI()
        bind(to: viewModel)
    }
    
    // MARK: Functions
    private func setupNavigationBar() {
        title = "Language Filter"
        
        let doneButton = UIBarButtonItem(
            barButtonSystemItem: .done,
            target: self,
            action: #selector(doneTapped)
        )
        navigationItem.rightBarButtonItem = doneButton
    }
    
    private func setupUI() {
        // searchController
        searchController.searchBar.placeholder = "Search"
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchResultsUpdater = self
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        
        // tableView
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor)
        ])
        configureDataSource()
    }
    
    private func bind(to viewModel: LanguageFilterViewModel) {
        viewModel.$languagesDisplayedList
            .receive(on: DispatchQueue.main)
            .sink { [weak self] languages in
                self?.applySnapshot(with: languages)
            }
            .store(in: &cancellables)
    }
    
    private func configureDataSource() {
        dataSource = UITableViewDiffableDataSource<Int, LanguageFilterDisplayItem>(tableView: tableView) {
            (tableView, indexPath, language) -> UITableViewCell? in
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell")
                ?? UITableViewCell()
            cell.textLabel?.text = language.name
            cell.accessoryType = language.isSelected ? .checkmark : .none
            return cell
        }
    }
    
    private func applySnapshot(with languages: [LanguageFilterDisplayItem]) {
        var snapshot = NSDiffableDataSourceSnapshot<Int, LanguageFilterDisplayItem>()
        snapshot.appendSections([0])
        snapshot.appendItems(languages)
        dataSource.apply(snapshot, animatingDifferences: false)
    }
    
    // MARK: Event Handler
    @objc private func doneTapped() {
        viewModel.returnFilter()
        dismiss(animated: true)
    }
}

// MARK: UITableViewDelegate
extension LanguageFilterViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let index = indexPath.row
        viewModel.didToggle(at: index)
    }
}

// MARK: UISearchResultsUpdating
extension LanguageFilterViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        viewModel.searchText = searchController.searchBar.text ?? ""
    }
}
