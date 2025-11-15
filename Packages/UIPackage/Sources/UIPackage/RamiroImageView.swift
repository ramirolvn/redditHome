//
//  RamiroImageView.swift
//  UIPackage
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import UIKit

public final class RamiroImageView: UIImageView {
    
    public override init(frame: CGRect = .zero) {
        super.init(frame: frame)
        backgroundColor = DesignSystemColors.cardBackground
        clipsToBounds = true
        contentMode = .scaleAspectFill
    }
    
    
    public convenience init() {
        self.init(frame: .zero)
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    
    
    private func configure() {
        clipsToBounds = true
        contentMode = .scaleAspectFill
        translatesAutoresizingMaskIntoConstraints = false
    }
}
