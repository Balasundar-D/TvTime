//
//  TableHeaderView.swift
//  TvTime
//
//  Created by Balasundar D on 22/07/25.
//

import UIKit

class TableHeaderView: UIView {
    private let imageName : String;
    private let titleLabel : UILabel = {
       let label = UILabel()
        label.layer.borderColor = UIColor.systemBackground.cgColor
        
        label.translatesAutoresizingMaskIntoConstraints = false
        
        label.textColor = .white
        label.font = .systemFont(ofSize: 20, weight: .bold)
        return label;
    }()

    private let secondaryLabel : UILabel = {
       let label = UILabel()
        label.layer.borderColor = UIColor.systemBackground.cgColor
        
        label.translatesAutoresizingMaskIntoConstraints = false
        
        label.textColor = .white
        label.font = .systemFont(ofSize: 12, weight: .semibold)
        return label;
    }()
    private let HeaderImageView : UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()
    
    init(frame: CGRect , title: String) {
        self.imageName = title
        super.init(frame: frame)
        addSubview(HeaderImageView)
        
        addGradient()
        addSubview(titleLabel)
        addSubview(secondaryLabel)
        applyConstraints()
           
       }
    
    private func applyConstraints()
    {
        let titleLabelConstraints = [
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -40),
            titleLabel.widthAnchor.constraint(equalToConstant: 200)
        ]
        let secondaryLabelConstraints = [
            secondaryLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            secondaryLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -10)
        ]
        NSLayoutConstraint.activate(titleLabelConstraints)
        NSLayoutConstraint.activate(secondaryLabelConstraints)
    }
    private func addGradient(){
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor.clear.cgColor,
            UIColor.black.cgColor
        ]
        
        gradientLayer.frame = bounds
        layer.addSublayer(gradientLayer)
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        HeaderImageView.frame = bounds
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    func configure(image : String,title : String,secondaryTitle : String){
        HeaderImageView.sd_setImage(with: URL(string: image), placeholderImage: UIImage(named: "replacement"))
        titleLabel.text = title;
        secondaryLabel.text = secondaryTitle
    }
}
