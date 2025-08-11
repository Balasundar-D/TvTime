//
//  ReleaseDateContentView.swift
//  TvTime
//
//  Created by Balasundar D on 25/07/25.
//

import Foundation
import UIKit

class ReleaseDateContentView : UIView,UIContentView{
    
    struct Configuration: UIContentConfiguration {
        func updated(for state: any UIConfigurationState) -> ReleaseDateContentView.Configuration {
            return self
        }

        var text: String? = ""
      
        
        func makeContentView() -> UIView & UIContentView {
            return ReleaseDateContentView(configuration: self)
        }
    }
    
    let titleLabel = UILabel()
    let subtitleLabel = UILabel()
    let iconImageView = UIImageView()
    let iconImage = UIImageView()
    let button = UIButton()
    
    var configuration: any UIContentConfiguration
    init(configuration: any UIContentConfiguration) {
        self.configuration = configuration
        super.init(frame: .zero)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(configuration: UIContentConfiguration) {
        guard configuration is Configuration else { return }
        titleLabel.text = "sample"
        subtitleLabel.text = "sample2"
    }
    
    private func setupViews() {
           titleLabel.font = UIFont.systemFont(ofSize: 15)
           subtitleLabel.font = UIFont.systemFont(ofSize: 15)
           iconImageView.contentMode = .scaleAspectFill
           iconImageView.layer.cornerRadius = 10
           iconImageView.image = UIImage(systemName: "calendar")
           iconImage.layer.cornerRadius = 10
           iconImage.image = UIImage(systemName: "eye")
           button.setImage(UIImage(systemName: "checkmark.circle"), for: .normal)
           iconImage.tintColor = .darkGray
           iconImageView.tintColor = .darkGray
           button.tintColor = .darkGray
           
           addSubview(titleLabel)
           addSubview(subtitleLabel)
           addSubview(iconImageView)
           addSubview(iconImage)
           addSubview(button)
       }
    
    
}

extension UICollectionViewListCell {
    func ReleaseDateConfiguration() -> ReleaseDateContentView.Configuration {
        ReleaseDateContentView.Configuration()
    }
    
    
}

