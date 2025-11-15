//
//  RamiroAlert.swift
//  UIPackage
//
//  Created by Ramiro Lima Vale Neto on 15/11/25.
//


import UIKit

public struct RamiroAlert {

    @MainActor public static func show(
        title: String,
        message: String,
        in controller: UIViewController,
        retryHandler: (() -> Void)? = nil
    ) {
        let ac = UIAlertController(title: title, message: message, preferredStyle: .alert)
        ac.view.tintColor = DesignSystemColors.brandPrimary
        
        if let retryHandler = retryHandler {
            ac.addAction(UIAlertAction(title: "Retry", style: .default, handler: { _ in retryHandler() }))
        }

        ac.addAction(UIAlertAction(title: "OK", style: .cancel))
        controller.present(ac, animated: true)
    }
}
