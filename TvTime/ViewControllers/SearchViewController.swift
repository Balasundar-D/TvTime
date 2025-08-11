//
//  SearchViewController.swift
//  TvTime
//
//  Created by Balasundar D on 21/07/25.
//

import UIKit

enum Section : Int {
    case Movies = 0
    case TvShows = 1
    case MyList = 2
}
class SearchViewController: UITableViewController, UISearchControllerDelegate, UISearchBarDelegate{
    var button = UIButton()
    var toggleBar : Bool = true
    var text : String = ""
    var shows : [Show] = []
    var searchModel = SearchModel.instance
    let searchController = {
        let searchController = UISearchController()
        searchController.isActive = true
        return searchController
    }()
    
    let db = DBManager.instance
    let sectionTitle : [String] = ["Movies","Tv Shows","My List"]
    override func viewDidLoad() {
        if let identifier = (self.navigationController )
        {
            print("-----------navigation controller is not nil---------------")
        }
        else{
            print("-----------navigation controller is nil---------------if")
        }
        super.viewDidLoad()
        view.bounds = UIScreen.main.bounds
        tableView = UITableView(frame: .zero, style: .grouped)
        tableView.register(SearchViewCell.self, forCellReuseIdentifier: SearchViewCell.identifier)
        tableView.register(SearchCell.self, forCellReuseIdentifier: SearchCell.identifier)
        view.backgroundColor = UIColor(white: 0.92, alpha: 1.0)
        let search = UISearchController(searchResultsController: nil)
       
        search.delegate = self
        search.searchBar.delegate = self
        navigationItem.searchController?.isActive = true
        navigationItem.searchController = search
        navigationItem.hidesSearchBarWhenScrolling = false
        
        
    
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int
    {
        if(toggleBar){return 3}
        else{
            return shows.count
        }
    }
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if(toggleBar){
            guard let cell = tableView.dequeueReusableCell(withIdentifier: SearchViewCell.identifier, for: indexPath)as? SearchViewCell
            else {
                return UITableViewCell()
            }
            switch indexPath.section {
            case Section.Movies.rawValue:
                cell.configure(with: db.getMovies(),controller: self.navigationController ?? UINavigationController(),tableView: self.tableView)
            case Section.TvShows.rawValue:
                cell.configure(with: db.getShow(), controller: self.navigationController ?? UINavigationController(),tableView: self.tableView)
            case Section.MyList.rawValue:
                cell.configure(with: [], controller: self.navigationController ?? UINavigationController(),tableView: self.tableView)
            default:
                print("error")
            }
            return cell;
        }
        else
        {
//            let imageDownloader = ImageDownloader.instance
//            let cell = UITableViewCell()
//            var contentConfiguration = cell.defaultContentConfiguration()
//            print("index path",indexPath.section)
//            contentConfiguration.text = shows[indexPath.section].name
//
//            contentConfiguration.secondaryText = shows[indexPath.section].releaseDate.dayText
//            contentConfiguration.image = imageDownloader.getImageFromUrl(val: shows[indexPath.section].profileImage)
//            cell.contentConfiguration = contentConfiguration
//            cell.contentView.layer.masksToBounds = true
//            cell.backgroundColor = .lightGray
//           
//            cell.addSubview(button)
//            cell.accessoryType = .checkmark
//            cell.accessoryType = .disclosureIndicator
//        
//            cell.selectionStyle = .gray
//            cell.contentView.layer.cornerRadius = 10
            
            guard let cell = tableView.dequeueReusableCell(withIdentifier: SearchCell.identifier, for: indexPath)as? SearchCell
            else {
                
                return UITableViewCell()
            }
            var show = shows[indexPath.section]
            cell.configure(show : show, tableView: self.tableView)
            cell.layer.cornerRadius = 10
            cell.layer.masksToBounds = true
           return cell
            
        }
    }
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        toggleBar = true
        tableView.reloadData()
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if(toggleBar){
            return 200
        }
        else{
            return 100
        }
    }
    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        if(toggleBar){
            return sectionTitle[section]
        }
        else{
            return nil
        }
    }
    
    override func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        if(toggleBar){
            guard let header = view as? UITableViewHeaderFooterView else{
                return
            }
            header.textLabel?.font = .boldSystemFont(ofSize: 15)
            header.textLabel?.textColor = .black
        }
    }
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        if(searchText.count > 0){
            toggleBar = false
            
            shows = db.filterMovies(str: searchText)
        
            tableView.reloadData()
        }
        else{
            toggleBar = true
            tableView.reloadData()
        }
    }
   
    func show(withId id: Show.ID) -> Show
    {
        let index = shows.indexOfShow(withId: id)
        return shows[index]
    }
    
    
    
    
}





