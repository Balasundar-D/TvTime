//
//  CommentListController.swift
//  TvTime
//
//  Created by Balasundar D on 08/08/25.
//

import Foundation
import UIKit

class CommentListController : UICollectionViewController
{
    
    typealias DataSource = UICollectionViewDiffableDataSource<Int, Comment.ID>
    typealias Snapshot = NSDiffableDataSourceSnapshot<Int,Comment.ID>
    
    let comments : [Comment] = Comment.sampleDate
    var dataSource : DataSource?
    init(){
        
        let layout = UICollectionViewCompositionalLayout { _, _ in
            let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),heightDimension: .absolute(100))
            let item = NSCollectionLayoutItem(layoutSize: itemSize)
            let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),heightDimension: .absolute(100))
            let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
            return NSCollectionLayoutSection(group: group)
        }
        super.init(collectionViewLayout: layout)
    }
    
    override func viewDidLoad()
    {
       
        collectionView.register(CommentCell.self, forCellWithReuseIdentifier: CommentCell.identifier)
        configureDataSource()
        updateSnapshot()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func getLayout() -> UICollectionViewFlowLayout
    {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = CGSize(width: 100, height: 100)
        return layout
    }
    func configureDataSource()
    {
        dataSource = DataSource(collectionView: collectionView, cellProvider: { collectionView, indexPath, itemIdentifier in
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CommentCell.identifier, for: indexPath)as? CommentCell
            else{
                return UICollectionViewCell()
            }
            cell.configure(userName: "userName1", comment: "very good", likeCount: 0)
            print(indexPath)
            
            
            return cell
        })
    }
    func updateSnapshot()
    {
        var snapshot = Snapshot()
        snapshot.appendSections([1])
        snapshot.appendItems(comments.map { $0.id })
        dataSource?.apply(snapshot)
    }
}


