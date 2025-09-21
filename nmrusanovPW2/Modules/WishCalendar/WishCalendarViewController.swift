//
//  WishMakerPresenter.swift
//  nmrusanovPW2
//
//  Created by Nick on 28.10.2025.
//


import UIKit

final class WishCalendarViewController: UIViewController {
    
    private enum Constants {
        static let collectionTop: CGFloat = 8
        static let contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 16, right: 0)
        static let sideInset: CGFloat = 16
        static let itemHeight: CGFloat = 170
    }
    
    private let eventStorage: WishEventStorageProtocol = WishEventStorage()
    
    private var events: [WishEventModel] = [
        WishEventModel(
            title: "Learn UIKit",
            description: "Finish the collection view homework and understand reusable cells better.",
            startDate: "25.03.2026 10:00",
            endDate: "25.03.2026 12:00"
        ),
        WishEventModel(
            title: "Work on VIPER",
            description: "Refactor routing from WishMaker screen to calendar screen using presenter and router.",
            startDate: "26.03.2026 14:00",
            endDate: "26.03.2026 16:00"
        )
    ]
    
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.alwaysBounceVertical = true
        collectionView.showsVerticalScrollIndicator = false
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
        configureCollection()
        loadEvents()
    }
    
    private func configureUI() {
        view.backgroundColor = .systemGroupedBackground
        title = "Wish Calendar"
        navigationItem.largeTitleDisplayMode = .never
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addEventTapped)
        )
    }
    
    private func configureCollection() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.contentInset = Constants.contentInset
        
        collectionView.register(
            WishEventCell.self,
            forCellWithReuseIdentifier: WishEventCell.reuseIdentifier
        )
        
        view.addSubview(collectionView)
        collectionView.pinHorizontal(to: view, Constants.sideInset)
        collectionView.pinBottom(to: view.safeAreaLayoutGuide.bottomAnchor)
        collectionView.pinTop(to: view.safeAreaLayoutGuide.topAnchor, Constants.collectionTop)
        
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.minimumInteritemSpacing = 0
            layout.minimumLineSpacing = 0
            layout.invalidateLayout()
        }
    }
    
    private func loadEvents() {
        events = eventStorage.loadEvents()
        collectionView.reloadData()
    }
    
    @objc private func addEventTapped() {
        let creationVC = WishEventCreationViewController()
        creationVC.delegate = self
        
        let navController = UINavigationController(rootViewController: creationVC)
        navController.modalPresentationStyle = .pageSheet
        
        present(navController, animated: true)
    }
}

extension WishCalendarViewController: UICollectionViewDataSource {
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        events.count
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: WishEventCell.reuseIdentifier,
            for: indexPath
        )
        
        guard let wishEventCell = cell as? WishEventCell else {
            return cell
        }
        
        wishEventCell.configure(with: events[indexPath.item])
        return wishEventCell
    }
}

extension WishCalendarViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        CGSize(
            width: collectionView.bounds.width,
            height: Constants.itemHeight
        )
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        print("Cell tapped at index \(indexPath.item)")
    }
}

extension WishCalendarViewController: WishEventCreationDelegate {
    func didCreateEvent(_ event: WishEventModel) {
        eventStorage.addEvent(event)
        events = eventStorage.loadEvents()
        collectionView.reloadData()
    }
}
