//
//  TitleCollectionViewCell.swift
//  TvTime
//
//  Created by Balasundar D on 28/07/25.
//

import UIKit

class TitleCollectionViewCell: UICollectionViewCell {
    var show : Show?
    var dbManager = DBManager.instance
    static let identifier = "TitleCollectionViewCell"
    var tableView : UITableView? = nil
    private let button : UIButton = {
        let button = UIButton()
        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(touchedInside), for: .touchUpInside)
        return button
    }()
    
    private let posterImageView : UIImageView = {
        let imageView = UIImageView();
       
        imageView.contentMode = .scaleAspectFill
        return imageView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(posterImageView)
        contentView.addSubview(button)
        button.backgroundColor = .black
        button.tintColor = .yellow
        button.layer.masksToBounds = true
        button.layer.borderColor = UIColor.yellow.cgColor
        addGradient()
        applyConstraints()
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
    private func applyConstraints(){
        let buttonConstraint = [
            button.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            button.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            button.heightAnchor.constraint(equalToConstant: 30),
            button.widthAnchor.constraint(equalToConstant: 30)
        ]
        NSLayoutConstraint.activate(buttonConstraint)
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        posterImageView.frame = contentView.bounds
    }
    
    public func configure(with show : Show, tableView : UITableView){
        posterImageView.sd_setImage(with: URL(string: show.profileImage), placeholderImage: UIImage(named: "replacement"))
        self.show = show
        self.tableView = tableView
        
        if(show.status != .none){
            print(show.name," ----  ",show.status)
            button.setImage(UIImage(systemName: "checkmark.rectangle.fill"), for: .normal)
        }
        else{
            button.setImage(UIImage(systemName: "plus.rectangle.fill"), for: .normal)
        }
    }
    @objc func touchedInside(_ sender: DoneButton){
        guard let show = show else
        {return}
            
        let temp = dbManager.addToWatchList(movieId: show.id, userId: "101", status: Status.WatchList.name)
            
        if(temp){
            tableView?.reloadData()
        }
    }
   
}
