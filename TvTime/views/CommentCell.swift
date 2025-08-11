//
//  CommentCell.swift
//  TvTime
//
//  Created by Balasundar D on 08/08/25.
//


import UIKit

class CommentCell : UICollectionViewCell{
    static let identifier = "CommentCellIdentifier"
    var profileImage = UIImageView()
    var userName = UILabel()
    var commentView = UITextView()
    var likeImage = UIImageView()
    var likesCount = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
       // likeImage.image = UIImage(systemName: "heart")
        profileImage.image = UIImage(systemName: "person.fill")
        setupViews()
    }
    func setupViews(){
        contentView.layer.borderColor = UIColor.black.cgColor
        contentView.layer.borderWidth = 2
        contentView.layer.cornerRadius = 10
        contentView.layer.masksToBounds = true
        contentView.addSubview(profileImage)
        contentView.addSubview(userName)
        contentView.addSubview(commentView)
        contentView.addSubview(likeImage)
        contentView.addSubview(likesCount)
        setupConstraints()
        
    }
    func setupConstraints()
    {
        profileImage.translatesAutoresizingMaskIntoConstraints = false
        userName.translatesAutoresizingMaskIntoConstraints = false
        commentView.translatesAutoresizingMaskIntoConstraints = false
        likeImage.translatesAutoresizingMaskIntoConstraints = false
        likesCount.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            profileImage.heightAnchor.constraint(equalToConstant: 25),
            profileImage.widthAnchor.constraint(equalToConstant: 25),
            userName.topAnchor.constraint(equalTo: contentView.topAnchor),
            profileImage.topAnchor.constraint(equalTo: contentView.topAnchor),
            profileImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 2),
            profileImage.heightAnchor.constraint(equalTo: contentView.heightAnchor,multiplier: 0.3),
            userName.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            userName.heightAnchor.constraint(equalTo: contentView.heightAnchor,multiplier: 0.3),
         commentView.widthAnchor.constraint(equalTo: contentView.widthAnchor),
            commentView.heightAnchor.constraint(equalTo: contentView.heightAnchor,multiplier: 0.3),
            commentView.topAnchor.constraint(equalTo: profileImage.bottomAnchor, constant: 1)
//            likeImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
//            likeImage.topAnchor.constraint(equalTo: commentView.bottomAnchor, constant: 0),
//            likeImage.heightAnchor.constraint(equalToConstant: 10),
//            likeImage.widthAnchor.constraint(equalToConstant: 10),
//            likesCount.topAnchor.constraint(equalTo: commentView.bottomAnchor, constant: 0),
//            likesCount.leadingAnchor.constraint(equalTo: likesCount.trailingAnchor, constant: 3)
            
        ])
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    func configure(userName : String,comment : String,likeCount : Int)
    {
        self.userName.text = userName
        self.commentView.text = comment
//        self.likesCount.text = likeCount.description
        
    }
}
