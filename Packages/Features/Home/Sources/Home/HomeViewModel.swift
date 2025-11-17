//
//  HomeCoordinating.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//

import Foundation
import Models
import NetworkPackage
import UIKit

@MainActor
public final class HomeViewModel {
    private let network: NetworkManagerProtocol
    private(set) public var posts: [Post?] = []
    private var imageCache = NSCache<NSString, UIImage>()
    private var aspectRatioCache = [String: CGFloat]()
    
    public init(
        network: NetworkManagerProtocol = NetworkManager(),
        imageCache: NSCache<NSString, UIImage>? = nil
    ) {
        self.network = network
        if let cache = imageCache {
            self.imageCache = cache
        } else {
            self.imageCache = NSCache<NSString, UIImage>()
        }
    }
    
    func fetch() async throws {
        let request = NetworkRequest(url: "https://www.reddit.com/.json", method: .GET)
        let response: NetworkResponse<RedditResponse> = try await network.request(request, responseType: RedditResponse.self)
        guard let children = response.data.data.children else { return }
        self.posts = children.map { $0.data }
    }
    
    func loadImage(for url: URL) async -> UIImage? {
        let key = url.absoluteString as NSString
        
        if let cached = imageCache.object(forKey: key) {
            return cached
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            if let img = UIImage(data: data) {
                imageCache.setObject(img, forKey: key)
                aspectRatioCache[url.absoluteString] = img.size.height / img.size.width
                return img
            }
        } catch { return nil }
        
        return nil
    }
    
    func aspectRatio(for url: URL) -> CGFloat? {
        aspectRatioCache[url.absoluteString]
    }
}
