//
//  MovieViewController.swift
//  TvTime
//
//  Created by Balasundar D on 21/07/25.
//

import UIKit
import SDWebImage

class MovieListViewController: UICollectionViewController  {
    
    var dataSource: DataSource?
    var movieDecoderInstance = MovieJsonDecoder.instance
    var shows : [Show] = []
    
    var movies : [Show] = []//Show.sampleData
    var db : DBManager = DBManager.instance
    var watchLaterFlag : Bool = false
    var watchNowFlag : Bool = false
    var watchedFlag : Bool = false
    var watchList : [Show] = []
    var watchLater : [Show] = []
    var watched : [Show] = []
    var defaultView : UIView = {
      var defaultView = UIView()
      
        return defaultView
    }()

    init()
    {
        let layout = UICollectionViewCompositionalLayout.list(using: UICollectionLayoutListConfiguration(appearance: .insetGrouped))
        super.init(collectionViewLayout: layout)
        print("inside init")
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
   
    override func viewDidLoad() {
        print("inside view did load")
        super.viewDidLoad()
        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(image: UIImage(systemName: "plus.circle.fill"), style: .done, target: self, action: #selector(navAddButton))]
        shows = db.getWatchListMovies()
        if(shows.count > 0){
            view = collectionView
            configureView()
        }
        else{
            view = defaultView
            defaultView.backgroundColor = .white
            configureDefaultView()
        }
     
       
    }
    func configureView() {
       
        let layout =  getLayout()
         collectionView.collectionViewLayout = layout
         collectionView.backgroundColor = UIColor(white: 0.92, alpha: 1.0)
        
         let cellRegistration = UICollectionView.CellRegistration(handler: cellRegistrationHandler)
         
         let headerReg = UICollectionView.SupplementaryRegistration<UICollectionViewListCell>(
                     elementKind: UICollectionView.elementKindSectionHeader
                 ) {
                     header, kind, indexPath in
                     let section = Section(rawValue: indexPath.section)!
                     
                     var content = UIListContentConfiguration.groupedHeader()
                     content.textProperties.font = .systemFont(ofSize: 20, weight: .heavy)
                     content.textProperties.adjustsFontSizeToFitWidth = true
                     content.text = {
                         if(section == .watched && self.watchedFlag){
                             return "Already Watched"
                         }
                         else if(section == .watchNow && self.watchNowFlag){
                             return "WatchList"
                             
                         }
                         else if(section == .watchLater && self.watchLaterFlag) {
                             return "Watch Later"
                             
                         }
                         else{
                             return ""
                         }}()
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
        
        
         updateSnapshot()
         collectionView.dataSource = dataSource
        
        
    }
    
   
    private func getLayout() -> UICollectionViewCompositionalLayout {
      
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
       
        var showw : Show
        
        if(indexPath.section == 0){
            let id = watched[indexPath.item].id
            showw = show(withId: id)
        }
        else if(indexPath.section == 1){
            let id = watchList[indexPath.item].id
            showw = show(withId: id)
        }
        else{
            let id = watchLater[indexPath.item].id
            showw = show(withId: id)
        }
        pushDetailViewForReminder(withId: showw)
        return false
        
    }
   
    override func viewIsAppearing(_ animated: Bool) {
       
        shows = db.getWatchListMovies()
        print(shows.count)
        if(shows.count > 0){
            view = collectionView
            configureView()
            self.updateSnapshot()
        }
        else{
            view = defaultView
            defaultView.backgroundColor = .white
            configureDefaultView()
        }
    }
    
    func pushDetailViewForReminder(withId show: Show)
    {
//        let show = show(withId: id)
//        print(show.name)
        let viewController = MovieViewController(show : show)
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
       
        guard let indexPath, let id = dataSource?.itemIdentifier(for: indexPath) else {
            return nil
        }
        let updateActionTitle = NSLocalizedString("WATCH LATER", comment: "Watch Later action title")
        let updateAction = UIContextualAction(style: .normal, title: updateActionTitle) {
            
            [weak self] _, _, completion in
           self?.addToWatchLater(withId: id)
           
           self?.updateSnapshot(reloading: [id])
            self?.collectionView.reloadData()
            completion(false)
            
            
        }
        return UISwipeActionsConfiguration(actions: [updateAction])
    }
    
    func deleteShow(withId id : Show.ID){
        let temp = db.deleteMovieRecordWithId(movieId: id, userId: "101")
        print(temp)
        let index = shows.indexOfShow(withId: id)
        shows.remove(at: index)
        view.reloadInputViews()
    }
    func addToWatchLater(withId id : Show.ID){
        let temp = db.changeStatus(movieId: id, userId: "101", status: Status.WatchLater.name)
        print(temp)
        var show = show(withId: id)
        show.updateStatus(.WatchLater)
        updateShow(show)
    }
    var label : UILabel = UILabel()
    var subtitleLabel = UILabel()
    var image : UIImageView = UIImageView()
    var button = UIButton()
    
    @objc func navAddButton()
    {
        let viewController = FormViewController()
        viewController.navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .cancel, target: self, action: #selector(didCancelAdd(_:)))
       
        let navigationController = UINavigationController(rootViewController: viewController)
        present(navigationController, animated: true)
    }
    @objc func didCancelAdd(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }
    override func viewDidAppear(_ animated: Bool) {
        shows = db.getWatchListMovies()
    }

}
