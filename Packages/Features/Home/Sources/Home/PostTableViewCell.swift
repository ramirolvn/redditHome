//
//  PostTableViewCell.swift
//  RedditHome
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//

import UIKit
import Models
import UIPackage

// MARK: - PostTableViewCell

final class PostTableViewCell: UITableViewCell {
    
    // MARK: Identifier
    static let reuseIdentifier = "PostTableViewCell"
    
    // MARK: UI Components
    let titleLabel = RamiroLabel(.title)
    let metaLabel = RamiroLabel(.small)
    let postImageView = RamiroImageView()
    
    // MARK: Constraints
    private var imageHeightConstraint: NSLayoutConstraint?
    
    // MARK: State
    private var currentImageURL: URL?
    
    // MARK: Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        configureUI()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}


// MARK: - UI Setup

private extension PostTableViewCell {
    
    func configureUI() {
        backgroundColor = DesignSystemColors.cardBackground
        titleLabel.numberOfLines = 0
        metaLabel.numberOfLines = 1
        
        postImageView.contentMode = .scaleAspectFill
        postImageView.clipsToBounds = true
    }
    
    func setupLayout() {
        [titleLabel, postImageView, metaLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        imageHeightConstraint = postImageView.heightAnchor.constraint(equalToConstant: 0)
        imageHeightConstraint?.isActive = true
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
            postImageView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            postImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            postImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
            metaLabel.topAnchor.constraint(equalTo: postImageView.bottomAnchor, constant: 8),
            metaLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            metaLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
}


// MARK: - Reuse Handling

extension PostTableViewCell {
    
    override func prepareForReuse() {
        super.prepareForReuse()
        postImageView.image = nil
        postImageView.isHidden = false
        imageHeightConstraint?.constant = 0
        currentImageURL = nil
    }
}


// MARK: - Configuration

extension PostTableViewCell {
    
    func configure(with post: Post?, viewModel: HomeViewModel) {
        guard let post = post else { return }
        
        titleLabel.text = post.title
        metaLabel.text = "\(post.ups ?? 0) ups • \(post.num_comments ?? 0) comments"
        
        guard let url = post.imageURL else {
            hideImage()
            return
        }
        currentImageURL = url
        
        if let aspect = viewModel.aspectRatio(for: url) {
            let width = contentView.bounds.width - 24
            imageHeightConstraint?.constant = width * aspect
            postImageView.isHidden = false
        }
        
        loadPostImage(from: url, using: viewModel)
    }
    
    private func hideImage() {
        postImageView.isHidden = true
        imageHeightConstraint?.constant = 0
    }
}


// MARK: - Image Loading

private extension PostTableViewCell {
    
    func loadPostImage(from url: URL, using viewModel: HomeViewModel) {
        
        Task { @MainActor in
            guard let image = await viewModel.loadImage(for: url) else {
                hideImage()
                return
            }
            
            guard currentImageURL == url else { return }
            
            postImageView.image = image
            updateImageHeight(image)
        }
    }
    
    func updateImageHeight(_ image: UIImage) {
        let width = contentView.bounds.width - 24
        let aspectRatio = image.size.height / image.size.width
        
        imageHeightConstraint?.constant = width * aspectRatio
        
        if let tableView = superview as? UITableView {
            tableView.beginUpdates()
            tableView.endUpdates()
        }
    }
}
