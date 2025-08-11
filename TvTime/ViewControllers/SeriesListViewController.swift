//
//  SeriesViewController.swift
//  TvTime
//
//  Created by Balasundar D on 21/07/25.
//

  
import UIKit
import SDWebImage
class SeriesListViewController: UICollectionViewController  {
    
    
    
    var dataSource: DataSource?
    var movieDecoderInstance = MovieJsonDecoder.instance
    var shows : [Show] = []
   
    var movies : [Show] = []
    var db : DBManager = DBManager.instance
   
    init()
    {
        let layout = UICollectionViewCompositionalLayout.list(using: UICollectionLayoutListConfiguration(appearance: .insetGrouped))
        super.init(collectionViewLayout: layout) 
        shows = db.getWatchListShows()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        print("inside view did load")
        super.viewDidLoad()
      
       let layout =  getLayout()
        collectionView.collectionViewLayout = layout
        collectionView.backgroundColor = UIColor(white: 0.92, alpha: 1.0)
       
        let cellRegistration = UICollectionView.CellRegistration(handler: cellRegistrationHandler)
        
        let headerReg = UICollectionView.SupplementaryRegistration<UICollectionViewListCell>(
                    elementKind: UICollectionView.elementKindSectionHeader
                ) {
                    header, kind, indexPath in
                    let section = Status(rawValue: indexPath.section)!
                    var content = UIListContentConfiguration.groupedHeader()
                    content.textProperties.font = .systemFont(ofSize: 20, weight: .heavy)
                    content.textProperties.adjustsFontSizeToFitWidth = true
                    content.text = section ==  .WatchList ? "Watch Now" : "Watch Later"
                    header.contentConfiguration = content
                }
        
        dataSource = DataSource(collectionView: collectionView) {
            (collectionView: UICollectionView, indexPath: IndexPath, itemIdentifier: Show.ID) in
            return collectionView.dequeueConfiguredReusableCell(
                using: cellRegistration, for: indexPath, item: itemIdentifier)
        }
        dataSource!.supplementaryViewProvider = { collectionView, kind, indexPath in
                    collectionView.dequeueConfiguredReusableSupplementary(using: headerReg, for: indexPath)
                }
        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(image: UIImage(systemName: "plus.circle.fill"), style: .done, target: self, action: nil)]
        
        updateSnapshot()
        collectionView.dataSource = dataSource
        
    }
    
    private func getLayout() -> UICollectionViewCompositionalLayout {
        print("inside getlayout")
        let layout = UICollectionViewCompositionalLayout { sectionIndex, layoutEnvironment in
            var listConfiguration = UICollectionLayoutListConfiguration(appearance: .insetGrouped)
            listConfiguration.showsSeparators = true
            listConfiguration.backgroundColor = .clear
            listConfiguration.headerMode = .supplementary
            listConfiguration.trailingSwipeActionsConfigurationProvider = self.makeActions
            listConfiguration.leadingSwipeActionsConfigurationProvider = self.makeLeadingActions
            let section = NSCollectionLayoutSection.list(using: listConfiguration, layoutEnvironment: layoutEnvironment)
            section.interGroupSpacing = 10
        
            return section
        }
        return layout
    }

    override func collectionView(_ collectionView: UICollectionView, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        let id = shows[indexPath.item].id
        
        pushDetailViewForReminder(withId: id)
        return false
        
    }
    
    
    
    func pushDetailViewForReminder(withId id: Show.ID)
    {
        let show = show(withId: id)
        print(show.name)
        let viewController = SeriesViewController(show : show)
            self.updateSnapshot(reloading: [show.id])

        
    navigationController?.pushViewController(viewController, animated: true)
}
    
    private func makeActions(for indexPath: IndexPath?) -> UISwipeActionsConfiguration? {
        guard let indexPath, let id = dataSource?.itemIdentifier(for: indexPath) else {
            return nil
        }
        let deleteActionTitle = NSLocalizedString("Delete", comment: "Delete action title")
        let deleteAction = UIContextualAction(style: .destructive, title: deleteActionTitle) {
            
            [weak self] _, _, completion in
           self?.deleteShow(withId: id)
           self?.updateSnapshot()
            completion(false)
            
        }
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
    
    private func makeLeadingActions(for indexPath: IndexPath?) -> UISwipeActionsConfiguration? {
        print("entered leading")
        guard let indexPath, let id = dataSource?.itemIdentifier(for: indexPath) else {
            return nil
        }
        let updateActionTitle = NSLocalizedString("WATCH LATER", comment: "Watch Later action title")
        let updateAction = UIContextualAction(style: .normal, title: updateActionTitle) {
            
            [weak self] _, _, completion in
           self?.addToWatchLater(withId: id)
            print("before snapshot update")
           self?.updateSnapshot(reloading: [id])
            completion(false)
            
            
        }
        return UISwipeActionsConfiguration(actions: [updateAction])
    }
    
    func deleteShow(withId id : Show.ID){
        let temp = db.deleteMovieRecordWithId(movieId: id, userId: "101")
        print(temp)
        let index = shows.indexOfShow(withId: id)
        shows.remove(at: index)
        
    }
    func addToWatchLater(withId id : Show.ID){
        let temp = db.changeStatus(movieId: id, userId: "101", status: Status.WatchLater.name)
        print(temp)
        var show = show(withId: id)
        show.updateStatus(.WatchLater)
        updateShow(show)
    }

    


}

