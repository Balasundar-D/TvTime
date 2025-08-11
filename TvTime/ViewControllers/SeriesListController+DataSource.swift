//
//  SeriesListController+DataSource.swift
//  TvTime
//
//  Created by Balasundar D on 01/08/25.
//

import Foundation
import UIKit

extension SeriesListViewController{
    
    typealias DataSource = UICollectionViewDiffableDataSource<Status, Show.ID>
    typealias Snapshot = NSDiffableDataSourceSnapshot<Status,Show.ID>
    
    func cellRegistrationHandler(cell: UICollectionViewListCell, indexPath: IndexPath, id: Show.ID) {
       
        let show = show(withId : id)
        var contentConfiguration = cell.defaultContentConfiguration()
        let imageDownloader = ImageDownloader.instance
        //var image : UIImage? = nil
//        Task{
//            do{
//                image =  try await imageDownloader.getAsyncImage(imageUrl: show.profileImage)
//                await MainActor.run {
//                    if(image != nil){
//                        updateSnapshot()
//                        contentConfiguration.image = image
//                    }
//                }
//                
//
//            }
//            catch {
//               image = UIImage(named: "replacement")
//                print("image is not retrieved")
//            }
//            
//        }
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
        
        snapshot.appendSections([Status.WatchList,Status.WatchLater])
        var watchList : [Show] = []
        var watchLater : [Show] = []
        for show in shows {
            if(show.status == .WatchList){
                watchList.append(show)
            }
            else{
                watchLater.append(show)
            }
        }
        snapshot.appendItems(watchList.map { $0.id } ,toSection: .WatchList)
        snapshot.appendItems(watchLater.map { $0.id }, toSection: .WatchLater)
        
        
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
        button.tintColor = .blue
        button.setImage(image, for: .normal)
        button.addTarget(self, action:  #selector(touchedInside), for: .touchUpInside)
        return UICellAccessory.CustomViewConfiguration(
            customView: button, placement: .trailing(displayed: .always))
        
    }
    @objc func touchedInside(_ sender: DoneButton)
    {
        guard let id = sender.id else { return }
        updateStatus(id : id)
        
    }
    func updateStatus(id : Show.ID)
    {
        
        var show = show(withId: id)
        show.updateStatus(.Watched)
        updateShow(show)
        updateSnapshot(reloading: [id])
        
    }

    
}
