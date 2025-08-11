//
//  SearchViewCell.swift
//  TvTime
//
//  Created by Balasundar D on 28/07/25.
//

import UIKit
import Foundation

class SearchViewCell: UITableViewCell{

    private var controller : UINavigationController? = nil
    static let identifier = "SearchViewCell"
    private var shows : [Show] = []
    private var tableView : UITableView? = nil
    private let collectionView : UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 140, height: 200)
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.register(TitleCollectionViewCell.self, forCellWithReuseIdentifier: TitleCollectionViewCell.identifier)
        return collectionView
    }()
    
     
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(collectionView)
        contentView.backgroundColor = .red
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        collectionView.frame = contentView.bounds
    }
    
    public func configure(with shows : [Show] , controller : UINavigationController , tableView : UITableView){
        self.shows = shows
        self.controller = controller
        self.tableView = tableView
        DispatchQueue.main.async { [weak self] in
            self?.collectionView.reloadData()
        }
    }
}
extension SearchViewCell : UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return shows.count
    }
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TitleCollectionViewCell.identifier, for: indexPath)as? TitleCollectionViewCell
        else{
            return UICollectionViewCell()
        }
        cell.configure(with: shows[indexPath.row] , tableView: tableView ?? UITableView())
        cell.layer.cornerRadius = 10
        cell.layer.masksToBounds = true
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let show = shows[indexPath.row]
        print(show.name," ",show.description ?? "default")
       
        let viewController = MovieViewController(show : show)
        self.controller?.pushViewController(viewController, animated: true)
       
    }
    
    func show(withId id: Show.ID) -> Show {
        let index = shows.indexOfShow(withId: id)
        return shows[index]
    }

    
}
