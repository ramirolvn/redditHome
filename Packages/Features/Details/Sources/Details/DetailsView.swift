//
//  DetailsView.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//

import SwiftUI
import Models
import UIPackage

// MARK: - DetailsView

public struct DetailsView: View {
    @ObservedObject private var viewModel: DetailsViewModel

    public init(viewModel: DetailsViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                imageSection

                textSection
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}


// MARK: - Sections

private extension DetailsView {

    var imageSection: some View {
        Group {
            if let url = viewModel.post.imageURL {
                ScrollView([.horizontal, .vertical]) {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let img):
                            img
                                .resizable()
                                .scaledToFit()
                                .fixedSize()
                        case .failure:
                            Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                        @unknown default:
                            EmptyView()
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .clipped()
            }
        }
    }

    var textSection: some View {
        VStack(alignment: .leading, spacing: 16) {

            RamiroLabelRepresentable(viewModel.post.title ?? "",
                                     style: .title)
                .frame(maxWidth: .infinity, alignment: .leading)

            if let body = viewModel.post.selftext, !body.isEmpty {
                RamiroLabelRepresentable(body, style: .body)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            RamiroLabelRepresentable(
                "\(viewModel.post.ups ?? 0) ups • \(viewModel.post.num_comments ?? 0) comments",
                style: .small
            )
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
