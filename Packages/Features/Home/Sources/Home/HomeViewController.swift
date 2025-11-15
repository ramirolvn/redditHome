//
//  HomeViewController.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//

import UIKit
import Models
import UIPackage

// MARK: - HomeViewController

public final class HomeViewController: UIViewController {
    
    // MARK: UI
    let tableView = UITableView(frame: .zero, style: .plain)
    
    // MARK: Dependencies
    let viewModel: HomeViewModel
    weak var coordinator: HomeCoordinating?
    
    // MARK: Init
    public init(viewModel: HomeViewModel = .init(), coordinator: HomeCoordinating? = nil) {
        self.viewModel = viewModel
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) not supported")
    }
    
    // MARK: Lifecycle
    public override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
        setupTableView()
        loadPosts()
    }
}


// MARK: - UI Setup

private extension HomeViewController {
    
    func configureUI() {
        view.backgroundColor = DesignSystemColors.appBackground
        title = "Reddit Home"
    }
    
    func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        tableView.register(PostTableViewCell.self,
                           forCellReuseIdentifier: PostTableViewCell.reuseIdentifier)
        
        tableView.estimatedRowHeight = 120
        tableView.rowHeight = UITableView.automaticDimension
        
        tableView.showsVerticalScrollIndicator = false
        
        tableView.dataSource = self
        tableView.delegate = self
    }
}


// MARK: - ViewModel Interaction

private extension HomeViewController {
    
    func loadPosts() {
        Task {
            do {
                try await viewModel.fetch()
                tableView.reloadData()
            } catch {
                showError(error)
            }
        }
    }
    
    func showError(_ error: Error) {
        RamiroAlert.show(
            title: "Error",
            message: error.localizedDescription,
            in: self,
            retryHandler: { [weak self] in
                self?.loadPosts()
            }
        )
    }
}


// MARK: - UITableViewDataSource

extension HomeViewController: UITableViewDataSource {
    
    public func tableView(_ tableView: UITableView,
                          numberOfRowsInSection section: Int) -> Int {
        viewModel.posts.count
    }
    
    public func tableView(_ tableView: UITableView,
                          cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: PostTableViewCell.reuseIdentifier,
            for: indexPath
        ) as? PostTableViewCell else {
            return UITableViewCell()
        }
        
        cell.configure(with: viewModel.posts[indexPath.row],
                       viewModel: viewModel)
        
        return cell
    }
}


// MARK: - UITableViewDelegate

extension HomeViewController: UITableViewDelegate {
    
    public func tableView(_ tableView: UITableView,
                          didSelectRowAt indexPath: IndexPath) {
        
        coordinator?.showDetails(for: viewModel.posts[indexPath.row])
    }
}
