//
//  WishMakerPresenter.swift
//  nmrusanovPW2
//
//  Created by Nick on 28.10.2025.
//


import UIKit

protocol WishCalendarRouterProtocol {
    func navigateToWishList()
    func presentWishCalendar()
}

class WishCalendarRouter: WishCalendarRouterProtocol {
    weak var viewController: UIViewController?

    init(viewController: UIViewController?) {
        self.viewController = viewController
    }

    func navigateToWishList() {
        let wishListVC = WishStoringViewController()
        viewController?.navigationController?.pushViewController(wishListVC, animated: true)
    }

    func presentWishCalendar() {
        let calendarVC = WishCalendarViewController()
        let nav = UINavigationController(rootViewController: calendarVC)
        nav.modalPresentationStyle = .pageSheet
        viewController?.present(nav, animated: true)
    }
}
