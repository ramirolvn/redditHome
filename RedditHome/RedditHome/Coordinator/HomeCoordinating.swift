//
//  HomeCoordinating.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import UIKit
import Models
import FeaturesDetails
import SwiftUI
import FeaturesHome

public final class AppCoordinator: HomeCoordinating {
    private let window: UIWindow
    private let navigationController: UINavigationController
    
    public init(window: UIWindow) {
        self.window = window
        self.navigationController = UINavigationController()
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
    
    public func start(homeViewController: UIViewController) {
        navigationController.viewControllers = [homeViewController]
    }
    
    public func showDetails(for post: Post?) {
        guard let post = post else { return }
        let detailsVM = DetailsViewModel(post: post)
        let detailsView = DetailsView(viewModel: detailsVM)
        let host = UIHostingController(rootView: detailsView)
        navigationController.pushViewController(host, animated: true)
    }
}
