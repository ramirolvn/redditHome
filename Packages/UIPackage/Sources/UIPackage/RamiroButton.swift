//
//  RamiroButton.swift
//  UIPackage
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import UIKit

public final class RamiroButton: UIButton {

    public enum Style {
        case primary
        case secondary
        case destructive
    }

    public init(_ style: Style, title: String) {
        super.init(frame: .zero)
        layer.cornerRadius = 10
        translatesAutoresizingMaskIntoConstraints = false
        setTitle(title, for: .normal)
        apply(style)
        heightAnchor.constraint(equalToConstant: 50).isActive = true
    }

    required init?(coder: NSCoder) { fatalError() }

    private func apply(_ style: Style) {
        switch style {
        case .primary:
            backgroundColor = .systemBlue
            setTitleColor(.white, for: .normal)

        case .secondary:
            backgroundColor = .systemGray5
            setTitleColor(.label, for: .normal)

        case .destructive:
            backgroundColor = .systemRed
            setTitleColor(.white, for: .normal)
        }
    }
}