//
//  RamiroLabel.swift
//  UIPackage
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import UIKit

public final class RamiroLabel: UILabel {

    public enum Style {
        case title
        case subtitle
        case body
        case small
    }

    public init(_ style: Style) {
        super.init(frame: .zero)
        apply(style)
        translatesAutoresizingMaskIntoConstraints = false
        numberOfLines = 0
    }

    required init?(coder: NSCoder) { fatalError() }

    private func apply(_ style: Style) {
        switch style {
        case .title:
            font = .systemFont(ofSize: 22, weight: .bold)
            textColor = DesignSystemColors.textPrimary

        case .subtitle:
            font = .systemFont(ofSize: 17, weight: .semibold)
            textColor = DesignSystemColors.textSecondary

        case .body:
            font = .systemFont(ofSize: 15, weight: .regular)
            textColor = DesignSystemColors.textPrimary

        case .small:
            font = .systemFont(ofSize: 12, weight: .regular)
            textColor = DesignSystemColors.textSecondary
        }
    }
}
