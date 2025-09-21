//
//  WishMakerRouterProtocol.swift
//  nmrusanovPW2
//
//  Created by Nick on 28.10.2025.
//

import UIKit

protocol WishMakerRouterProtocol: AnyObject {
    func navigateToWishList()
    func presentWishCalendar()
    static func createWishMakerModule() -> UIViewController
}

