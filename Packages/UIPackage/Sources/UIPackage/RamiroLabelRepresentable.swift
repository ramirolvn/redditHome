//
//  RamiroLabelRepresentable.swift
//  UIPackage
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import SwiftUI
import UIKit

public struct RamiroLabelRepresentable: UIViewRepresentable {
    
    private let text: String
    private let style: RamiroLabel.Style
    
    public init(_ text: String, style: RamiroLabel.Style) {
        self.text = text
        self.style = style
    }
    
    public func makeUIView(context: Context) -> UILabelWrapper {
        let wrapper = UILabelWrapper(style: style)
        return wrapper
    }
    
    public func updateUIView(_ uiView: UILabelWrapper, context: Context) {
        uiView.updateText(text)
    }
}

public final class UILabelWrapper: UIView {
    
    private let label: RamiroLabel
    
    init(style: RamiroLabel.Style) {
        self.label = RamiroLabel(style)
        super.init(frame: .zero)
        
        self.translatesAutoresizingMaskIntoConstraints = false
        label.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(label)
        
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: topAnchor),
            label.leadingAnchor.constraint(equalTo: leadingAnchor),
            label.trailingAnchor.constraint(equalTo: trailingAnchor),
            label.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    func updateText(_ text: String) {
        label.text = text
        label.preferredMaxLayoutWidth = UIScreen.main.bounds.width - 32
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        label.preferredMaxLayoutWidth = bounds.width
    }
    
    public override var intrinsicContentSize: CGSize {
        let size = label.sizeThatFits(
            CGSize(width: UIScreen.main.bounds.width - 32,
                   height: CGFloat.greatestFiniteMagnitude)
        )
        return CGSize(width: size.width, height: size.height)
    }
}
