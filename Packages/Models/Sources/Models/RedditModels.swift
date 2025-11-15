//
//  RedditModels.swift
//  Models
//
//  Created by Ramiro on 15/11/25.
//

import Foundation

public struct RedditResponse: Codable, Sendable {
    public let data: ListingData
}

public struct ListingData: Codable, Sendable {
    public let children: [PostContainer]?
}

public struct PostContainer: Codable, Sendable {
    public let data: Post?
}


// MARK: - Post Model

public struct Post: Codable, Identifiable, Sendable {
    public let id: String?
    public let title: String?
    public let num_comments: Int?
    public let ups: Int?
    public let selftext: String?
    public let thumbnail: String?
    public let preview: Preview?
    
    public var imageURL: URL? {
        if let urlString = preview?.images?.first?.source?.url {
            return URL(string: urlString.replacingOccurrences(of: "&amp;", with: "&"))
        }
        return nil
    }
    
    init(id: String = UUID().uuidString,
        title: String? = nil,
        num_comments: Int? = nil,
        ups: Int? = nil,
        selftext: String? = nil,
        thumbnail: String? = nil,
        preview: Preview? = nil) {
        self.id = id
        self.title = title
        self.num_comments = num_comments
        self.ups = ups
        self.selftext = selftext
        self.thumbnail = thumbnail
        self.preview = preview
    }
}

public struct Preview: Codable, Sendable {
    public let images: [PreviewImage]?
    
    public init(images: [PreviewImage]? = nil) {
        self.images = images
    }
}

public struct PreviewImage: Codable, Sendable {
    public let source: ImageSource?
    
    init(source: ImageSource? = nil) {
        self.source = source
    }
}

public struct ImageSource: Codable, Sendable {
    public let url: String?
    public let width: Int?
    public let height: Int?
    
    init(url: String? = nil, width: Int? = nil, height: Int? = nil) {
        self.url = url
        self.width = width
        self.height = height
    }
}
