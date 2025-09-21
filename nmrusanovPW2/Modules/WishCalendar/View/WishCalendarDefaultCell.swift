//
//  WishCalendarDefaultCell.swift
//  nmrusanovPW2
//
//  Created by Nick on 05.03.2026.
//


import UIKit

final class WishCalendarDefaultCell: UICollectionViewCell {
    
    static let reuseIdentifier = "WishCalendarDefaultCell"
    
    private enum Constants {
        static let cornerRadius: Double = 16
        static let padding: Double = 16
    }
    
    private let containerView = UIView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        titleLabel.text = nil
        subtitleLabel.text = nil
    }
    
    func configure(title: String) {
        titleLabel.text = title
        subtitleLabel.text = "Temporary event preview for point 4"
    }
    
    private func configureUI() {
        backgroundColor = .clear
        
        contentView.addSubview(containerView)
        containerView.pin(to: contentView)
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = Constants.cornerRadius
        
        containerView.addSubview(titleLabel)
        containerView.addSubview(subtitleLabel)
        
        titleLabel.font = .boldSystemFont(ofSize: 18)
        titleLabel.textColor = .label
        titleLabel.numberOfLines = 2
        
        subtitleLabel.font = .systemFont(ofSize: 14)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.numberOfLines = 2
        
        titleLabel.pinTop(to: containerView, Constants.padding)
        titleLabel.pinLeft(to: containerView, Constants.padding)
        titleLabel.pinRight(to: containerView, Constants.padding)
        
        subtitleLabel.pinTop(to: titleLabel.bottomAnchor, 8)
        subtitleLabel.pinLeft(to: containerView, Constants.padding)
        subtitleLabel.pinRight(to: containerView, Constants.padding)
        subtitleLabel.pinBottom(to: containerView, Constants.padding, .lsOE)
    }
}
