//
//  HomeIntegrationTests.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import XCTest
@testable import FeaturesHome
@testable import Models

final class HomeViewUITests: XCTestCase {
    
    // MARK: - Helpers
    @MainActor
    func makeSUT(response: RedditResponse) -> HomeViewController {
        let mock = MockNetwork(behavior: .success(response))
        let vm = HomeViewModel(network: mock)
        let vc = HomeViewController(viewModel: vm, coordinator: nil)
        vc.loadViewIfNeeded()
        return vc
    }
    
    @MainActor
    func testHomeViewRendersCellsWithMockData() async throws {
        
        let post1 = Post(id: "1", title: "P1", num_comments: 1, ups: 2)
        let post2 = Post(id: "2", title: "P2", num_comments: 3, ups: 4)
        
        let container1 = PostContainer(data: post1)
        let container2 = PostContainer(data: post2)
        let listing = ListingData(children: [container1, container2])
        let response = RedditResponse(data: listing)
        
        let sut = makeSUT(response: response)
        
        try await sut.viewModel.fetch()
        
        await MainActor.run {
            sut.tableView.reloadData()
        }
        
        let rows = sut.tableView.numberOfRows(inSection: 0)
        XCTAssertEqual(rows, 2)
        
        let indexPath = IndexPath(row: 0, section: 0)
        
        let cell = sut.tableView.cellForRow(at: indexPath) as? PostTableViewCell
        
        XCTAssertNotNil(cell)
        XCTAssertEqual(cell?.titleLabel.text, "P1")
    }
}
