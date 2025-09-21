//
//  WishEventCell.swift
//  nmrusanovPW2
//
//  Created by Nick on 25.03.2026.
//


import UIKit

final class WishEventCell: UICollectionViewCell {
    
    static let reuseIdentifier: String = "WishEventCell"
    
    private enum Constants {
        static let offset: CGFloat = 8
        static let cornerRadius: CGFloat = 20
        
        static let titleTop: CGFloat = 16
        static let titleLeading: CGFloat = 16
        static let titleTrailing: CGFloat = 16
        
        static let descriptionTop: CGFloat = 8
        static let datesTop: CGFloat = 12
        static let bottomInset: CGFloat = 16
        
        static let backgroundColor: UIColor = .white
        static let titleFont: UIFont = .boldSystemFont(ofSize: 20)
        static let descriptionFont: UIFont = .systemFont(ofSize: 15)
        static let dateFont: UIFont = .systemFont(ofSize: 13, weight: .medium)
    }
    
    private let wrapView: UIView = UIView()
    private let titleLabel: UILabel = UILabel()
    private let descriptionLabel: UILabel = UILabel()
    private let startDateLabel: UILabel = UILabel()
    private let endDateLabel: UILabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureWrap()
        configureTitleLabel()
        configureDescriptionLabel()
        configureStartDateLabel()
        configureEndDateLabel()
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        titleLabel.text = nil
        descriptionLabel.text = nil
        startDateLabel.text = nil
        endDateLabel.text = nil
    }
    
    func configure(with event: WishEventModel) {
        titleLabel.text = event.title
        descriptionLabel.text = event.description
        startDateLabel.text = "Start Date: \(event.startDate)"
        endDateLabel.text = "End Date: \(event.endDate)"
    }
    
    // MARK: - UI Configuration
    private func configureWrap() {
        contentView.addSubview(wrapView)
        wrapView.pin(to: contentView, Constants.offset)
        wrapView.layer.cornerRadius = Constants.cornerRadius
        wrapView.backgroundColor = Constants.backgroundColor
        
        wrapView.layer.shadowColor = UIColor.black.cgColor
        wrapView.layer.shadowOpacity = 0.08
        wrapView.layer.shadowOffset = CGSize(width: 0, height: 4)
        wrapView.layer.shadowRadius = 10
    }
    
    private func configureTitleLabel() {
        wrapView.addSubview(titleLabel)
        titleLabel.textColor = .black
        titleLabel.font = Constants.titleFont
        titleLabel.numberOfLines = 2
        
        titleLabel.pinTop(to: wrapView, Constants.titleTop)
        titleLabel.pinLeft(to: wrapView, Constants.titleLeading)
        titleLabel.pinRight(to: wrapView, Constants.titleTrailing)
    }
    
    private func configureDescriptionLabel() {
        wrapView.addSubview(descriptionLabel)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.font = Constants.descriptionFont
        descriptionLabel.numberOfLines = 0
        
        descriptionLabel.pinTop(to: titleLabel.bottomAnchor, Constants.descriptionTop)
        descriptionLabel.pinLeft(to: wrapView, Constants.titleLeading)
        descriptionLabel.pinRight(to: wrapView, Constants.titleTrailing)
    }
    
    private func configureStartDateLabel() {
        wrapView.addSubview(startDateLabel)
        startDateLabel.textColor = .systemBlue
        startDateLabel.font = Constants.dateFont
        startDateLabel.numberOfLines = 1
        
        startDateLabel.pinTop(to: descriptionLabel.bottomAnchor, Constants.datesTop)
        startDateLabel.pinLeft(to: wrapView, Constants.titleLeading)
        startDateLabel.pinRight(to: wrapView, Constants.titleTrailing)
    }
    
    private func configureEndDateLabel() {
        wrapView.addSubview(endDateLabel)
        endDateLabel.textColor = .systemPink
        endDateLabel.font = Constants.dateFont
        endDateLabel.numberOfLines = 1
        
        endDateLabel.pinTop(to: startDateLabel.bottomAnchor, 6)
        endDateLabel.pinLeft(to: wrapView, Constants.titleLeading)
        endDateLabel.pinRight(to: wrapView, Constants.titleTrailing)
        endDateLabel.pinBottom(to: wrapView, Constants.bottomInset, .lsOE)
    }
}