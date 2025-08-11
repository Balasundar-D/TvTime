//
//  MovieCollectionViewCell.swift
//  TvTime
//
//  Created by Balasundar D on 21/07/25.
//

import UIKit

class MovieCollectionViewCell: UICollectionViewListCell {
    override init(frame: CGRect) {
        super.init(frame: frame) 
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func updateConfiguration(using state: UICellConfigurationState) {
        super.updateConfiguration(using: state)
        contentView.backgroundColor = .white
        layer.cornerRadius = 8
        layer.masksToBounds = true
        
    }
    
}

