//
//  RamiroLoadingView.swift
//  UIPackage
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import UIKit

public final class RamiroLoadingView: UIView {

    private let spinner = UIActivityIndicatorView(style: .large)

    public override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func setup() {
        backgroundColor = UIColor.black.withAlphaComponent(0.25)
        spinner.translatesAutoresizingMaskIntoConstraints = false
        spinner.startAnimating()

        addSubview(spinner)

        NSLayoutConstraint.activate([
            spinner.centerXAnchor.constraint(equalTo: centerXAnchor),
            spinner.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}