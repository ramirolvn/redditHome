//
//  Container+App.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import UIKit
import Swinject
import Models
import NetworkPackage
import FeaturesHome

@MainActor
public let appContainer: Container = {
    let container = Container()
    
    container.register(NetworkManagerProtocol.self) { _ in
        NetworkManager()
    }.inObjectScope(.container)
    
    container.register(HomeViewModel.self) { resolver in
        let network = resolver.resolve(NetworkManagerProtocol.self)!
        return HomeViewModel(network: network)
    }


    
    container.register(HomeViewController.self) { resolver in
        let vm = resolver.resolve(HomeViewModel.self)!
        return HomeViewController(viewModel: vm, coordinator: resolver.resolve(HomeCoordinating.self))
    }
    
    return container
}()
