//
//  ShowViewListControllerDataSource.swift
//  IMDB_clone
//
//  Created by Balasundar D on 17/07/25.
//
 
import Foundation
import UIKit

extension MovieListViewController{
    
    typealias DataSource = UICollectionViewDiffableDataSource<Status, Show.ID>
    typealias Snapshot = NSDiffableDataSourceSnapshot<Status,Show.ID>
    
    func cellRegistrationHandler(cell: UICollectionViewListCell, indexPath: IndexPath, id: Show.ID) {
        
        let show = show(withId : id)
        var contentConfiguration = cell.defaultContentConfiguration()
        let imageDownloader = ImageDownloader.instance
        
        
        contentConfiguration.image =  imageDownloader.getImageFromUrl(val: show.profileImage)
        
        contentConfiguration.textProperties.font = .systemFont(ofSize: 21, weight: .bold)
        contentConfiguration.textProperties.numberOfLines = 2
        contentConfiguration.imageProperties.maximumSize = CGSize(width: 65, height: 65)
        contentConfiguration.text = show.name
        contentConfiguration.secondaryText = show.duration.runTime
        
        let doneButtonConfiguration = doneButtonConfiguration(for: show)
        
        cell.accessories = [.customView(configuration: doneButtonConfiguration)]
        cell.contentConfiguration = contentConfiguration
        
    }
    
    func show(withId id: Show.ID) -> Show {
        let index = shows.indexOfShow(withId: id)
        return shows[index]
    }
    
    func updateShow(_ show : Show){
        let index = shows.indexOfShow(withId: show.id)
        shows[index] = show
    }
    
    func updateSnapshot(reloading ids: [Show.ID] = []){
        var snapshot = Snapshot()
        
        snapshot.appendSections([Status.Watched,Status.WatchList,Status.WatchLater])
        var watchList : [Show] = []
        var watchLater : [Show] = []
        var watched : [Show] = []
        for show in shows {
            if(show.status == .WatchList){
                watchList.append(show)
                
            }
            else if (show.status == .WatchLater){
                watchLater.append(show)
                
            }
            else{
                watched.append(show)
                
            }
            
        }
        if(!watched.isEmpty) {
            snapshot.appendItems(watched.map { $0.id }, toSection: .Watched)
            watchedFlag = true
        }
        else{
            watchedFlag = false
        }
        if(!watchList.isEmpty){
            snapshot.appendItems(watchList.map { $0.id } ,toSection: .WatchList)
            watchNowFlag = true
        }
        else{
            watchNowFlag = false
        }
        if(!watchLater.isEmpty){
            snapshot.appendItems(watchLater.map { $0.id }, toSection: .WatchLater)
            watchLaterFlag = true
        }
        else{
            watchLaterFlag = false
        }
        
        
        if !ids.isEmpty {
            snapshot.reloadItems(ids)
        }
        dataSource?.apply(snapshot)
    }
    
    
    private func doneButtonConfiguration(for show:  Show)
    -> UICellAccessory.CustomViewConfiguration
    {
        
        var symbolName = "checkmark.circle"
        if(show.status == .Watched)
        {
            symbolName = "checkmark.circle.fill"
        }
        
        let symbolConfiguration = UIImage.SymbolConfiguration(textStyle: .title1)
        let image = UIImage(systemName: symbolName, withConfiguration: symbolConfiguration)
        let button = DoneButton()
        button.id = show.id
        button.tintColor = .darkGray
        button.setImage(image, for: .normal)
        button.addTarget(self, action:  #selector(touchedInside), for: .touchUpInside)
        return UICellAccessory.CustomViewConfiguration(customView: button, placement: .trailing(displayed: .always))
        
    }
    
    
    @objc func touchedInside(_ sender: DoneButton){
        
        guard let id = sender.id else { return }
        updateStatus(id : id)
        
    }
    func updateStatus(id : Show.ID)
    {
        var show = show(withId: id)
        if(show.status == .Watched){
            show.updateStatus(.WatchList)
            print(db.changeStatus(movieId: show.id, userId: "101", status: Status.WatchList.name))
        }
        else
        {
            show.updateStatus(.Watched)
            print(db.changeStatus(movieId: show.id, userId: "101", status: Status.Watched.name))
        }
        updateShow(show)
        updateSnapshot(reloading: [id])
        collectionView.reloadData()
    }
    
}
