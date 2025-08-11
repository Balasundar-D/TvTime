//
//  SearchCell.swift
//  TvTime
//
//  Created by Balasundar D on 02/08/25.
//

import UIKit
import Foundation

class SearchCell : UITableViewCell{
    static let identifier = "SearchCell"
    var label : UILabel = UILabel()
    var profileImage : UIImageView = UIImageView()
    var subtitleLabel : UILabel = UILabel()
    var button : UIButton = UIButton()
    var db = DBManager.instance
    var show : Show?
    var tableView : UITableView = UITableView()
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        contentView.backgroundColor = .white

    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    func setupViews(){
        contentView.addSubview(label)
        contentView.addSubview(profileImage)
        contentView.addSubview(subtitleLabel)
        contentView.addSubview(button)
      
        button.backgroundColor = .black
        button.tintColor = .yellow
        button.layer.masksToBounds = true
        button.layer.borderColor = UIColor.yellow.cgColor
        
        label.translatesAutoresizingMaskIntoConstraints = false
        profileImage.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(touchedInside), for: .touchUpInside)
        label.font = UIFont(name: "New York", size: 20)
        setupConstraints()
    }
    func setupConstraints()
    {
        NSLayoutConstraint.activate([
            
            profileImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            profileImage.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            profileImage.widthAnchor.constraint(equalToConstant: 75),
            profileImage.heightAnchor.constraint(equalToConstant: 75),
            
            label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            label.widthAnchor.constraint(equalToConstant: 200),
            subtitleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            subtitleLabel.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 10),
            button.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            button.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            button.widthAnchor.constraint(equalToConstant: 35),
            button.heightAnchor.constraint(equalToConstant: 35)
        ])
    }
    func configure(show : Show, tableView : UITableView)
    {
        self.tableView = tableView
        profileImage.sd_setImage(with: URL(string: show.getProfileImage()), placeholderImage: UIImage(named: "replacement"), context: .none)
        self.show = show
        profileImage.contentMode = .scaleAspectFill
        profileImage.clipsToBounds = true
        label.text = show.getName()
        label.numberOfLines = 2
        label.textAlignment = .center
        //subtitleLabel.text = show.getReleaseDate()
        subtitleLabel.numberOfLines = 1
        if(show.status == .none){
            button.setImage(UIImage(systemName: "plus.square.fill"), for: .normal)
        }
        else{
            button.setImage(UIImage(systemName: "checkmark.square.fill"), for: .normal)
        }
        
    }
    
    override func updateConfiguration(using state: UICellConfigurationState) {
        super.updateConfiguration(using: state)
        contentView.backgroundColor = .white
        layer.cornerRadius = 15
        layer.masksToBounds = true
        
    }
    
    @objc func touchedInside()
    {
        print("inside touched inside")
        if let show = show {
            if db.addToWatchList(movieId: show.id, userId: "101", status: Status.WatchList.name)
            {
                button.setImage(UIImage(systemName: "checkmark.square.fill"), for: .normal)
            }
        }
    }
}
