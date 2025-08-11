//
//  SampleTableViewCell.swift
//  TvTime
//
//  Created by Balasundar D on 22/07/25.
//

import UIKit

class SampleTableViewCell: UITableViewCell {
    
    static let identifier = "SampleTableViewCell"
    
    let titleLabel = UILabel()
    let subtitleLabel = UILabel()
    let iconImageView = UIImageView()
    let iconImage = UIImageView()
    let button = UIButton()
    let view = UIView()
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupSubviews()
        
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupSubviews()
    }
    
    private func setupSubviews() {
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImage.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)
        view.addSubview(iconImageView)
        view.addSubview(iconImage)
        view.addSubview(button)
        contentView.addSubview(view)
        
        titleLabel.font =  UIFont.systemFont(ofSize: 15, weight: .light)
        subtitleLabel.font =  UIFont.systemFont(ofSize: 15, weight: .light)
        iconImageView.contentMode = .scaleAspectFill
        iconImageView.layer.cornerRadius = 10
        iconImageView.image = UIImage(systemName: "calendar")
        iconImage.layer.cornerRadius = 10
        iconImage.image = UIImage(systemName: "eye")
        button.setImage( UIImage(systemName: "checkmark.circle"), for: .normal)
        iconImage.tintColor = .darkGray
        iconImageView.tintColor = .darkGray
        button.tintColor = .darkGray
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 10),
            titleLabel.centerYAnchor.constraint(equalTo: iconImageView.centerYAnchor),
            titleLabel.widthAnchor.constraint(equalToConstant: 100),
            titleLabel.heightAnchor.constraint(equalToConstant: 30),
            
            iconImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            iconImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 20),
            iconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            iconImage.leadingAnchor.constraint(equalTo: titleLabel.trailingAnchor, constant: 30),
            iconImage.centerYAnchor.constraint(equalTo: iconImageView.centerYAnchor),
            iconImage.widthAnchor.constraint(equalToConstant: 20),
            iconImage.heightAnchor.constraint(equalToConstant: 20),
            
            subtitleLabel.leadingAnchor.constraint(equalTo: iconImage.trailingAnchor, constant: 10),
            subtitleLabel.centerYAnchor.constraint(equalTo: iconImageView.centerYAnchor),
            subtitleLabel.widthAnchor.constraint(equalToConstant: 100),
            subtitleLabel.heightAnchor.constraint(equalToConstant: 100),
            button.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            button.centerYAnchor.constraint(equalTo: iconImageView.centerYAnchor),
            button.widthAnchor.constraint(equalToConstant: 30),
            button.heightAnchor.constraint(equalToConstant: 30),
        ])
    }
    
    func configure(with title: String, subtitle: String) {
        titleLabel.text = title
        subtitleLabel.text = subtitle
        
    }
}
