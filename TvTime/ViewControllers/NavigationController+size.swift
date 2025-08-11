//
//  NavigationController+size.swift
//  TvTime
//
//  Created by Balasundar D on 04/08/25.
//

import Foundation
import UIKit
extension UINavigationBar {

    override open func sizeThatFits(_ size: CGSize) -> CGSize {
        return CGSize(width: UIScreen.main.bounds.size.width, height: 80.0)
    }

}
