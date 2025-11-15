//
//  DetailsViewModel.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//

import Foundation
import Models
import SwiftUI

public final class DetailsViewModel: ObservableObject {
    @Published public var post: Post
    public init(post: Post) { self.post = post }
}
