//
//  DesignSytemTextField.swift
//  UIPackage
//
//  Created by Ramiro Lima Vale Neto on 03/07/25.
//

import UIKit

final class DesignSystemTextField: UITextField {

    // MARK: - Configuration
    private let contentPadding = UIEdgeInsets(top: 14, left: 16, bottom: 14, right: 16)
    private let cornerRadius: CGFloat = 10
    private let borderWidth: CGFloat = 1

    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        setupObservers()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
        setupObservers()
    }

    // MARK: - Setup
    private func setupView() {
        backgroundColor = DesignSystemColors.inputBackground
        textColor = DesignSystemColors.primaryText
        font = UIFont.systemFont(ofSize: 16)
        layer.cornerRadius = cornerRadius
        layer.borderWidth = borderWidth
        layer.borderColor = DesignSystemColors.inputBorder.cgColor
        clearButtonMode = .whileEditing

        // Optional: placeholder styling via NSAttributedString
        if let placeholder = placeholder {
            attributedPlaceholder = NSAttributedString(
                string: placeholder,
                attributes: [.foregroundColor: DesignSystemColors.placeholderText]
            )
        }

        accessibilityIdentifier = "designSystemTextField"
    }

    private func setupObservers() {
        addTarget(self, action: #selector(onFocus), for: .editingDidBegin)
        addTarget(self, action: #selector(onBlur), for: .editingDidEnd)
    }

    // MARK: - Focus Handlers
    @objc private func onFocus() {
        layer.borderColor = DesignSystemColors.inputFocusedBorder.cgColor
    }

    @objc private func onBlur() {
        layer.borderColor = DesignSystemColors.inputBorder.cgColor
    }

    // MARK: - Text Insets
    override func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: contentPadding)
    }

    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: contentPadding)
    }

    override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: contentPadding)
    }
}
