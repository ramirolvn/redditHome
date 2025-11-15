//
//  HomeViewModelTests.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//

import XCTest
@testable import FeaturesHome
@testable import Models

final class HomeViewModelTests: XCTestCase {
    
    func makeSampleResponse() -> RedditResponse {
        let img = ImageSource(url: nil, width: nil, height: nil)
        let previewImage = PreviewImage(source: img)
        let preview = Preview(images: [previewImage])
        
        let post = Post(
            id: "1",
            title: "Test Title",
            num_comments: 5,
            ups: 10,
            selftext: "Body",
            thumbnail: nil,
            preview: preview
        )
        
        let container = PostContainer(data: post)
        let listing = ListingData(children: [container])
        
        return RedditResponse(data: listing)
    }
    
    @MainActor
    func testFetchSuccessPopulatesPosts() async throws {
        let response = makeSampleResponse()
        let mock = MockNetwork(behavior: .success(response))
        
        let vm = HomeViewModel(network: mock)
        
        try await vm.fetch()
        
        XCTAssertEqual(vm.posts.count, 1)
        XCTAssertEqual(vm.posts.first??.title, "Test Title")
    }
    
    @MainActor
    func testFetchFailureThrows() async {
        let mock = MockNetwork(behavior: .failure(NSError(domain: "mock", code: 1)))
        
        let vm = HomeViewModel(network: mock)
        
        await XCTAssertThrowsErrorAsync {
            try await vm.fetch()
        }
    }
}


// MARK: - Async Error Helper
extension XCTestCase {
    func XCTAssertThrowsErrorAsync(
        _ expression: @escaping @Sendable () async throws -> Void,
        file: StaticString = #filePath,
        line: UInt = #line
    ) async {
        
        do {
            try await expression()
            XCTFail("Expected to throw but did not", file: file, line: line)
        } catch {
            // success
        }
    }
}
