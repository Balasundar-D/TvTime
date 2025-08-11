import UIKit

class SeriesViewController : UIViewController {
    var show: Show
    var db: DBManager = DBManager.instance
    init(show : Show  ){
        self.show = show
       
        super.init(nibName: nil, bundle: nil)
    }
    var movieDecoderInstance = MovieJsonDecoder.instance
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    private  let sampleTableView : UITableView = {
        
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        tableView.register(SearchViewCell.self, forCellReuseIdentifier: SearchViewCell.identifier)
        tableView.register(SampleTableViewCell.self, forCellReuseIdentifier: SampleTableViewCell.identifier)
        tableView.register(DescriptionCell.self, forCellReuseIdentifier: DescriptionCell.identifier)
        return tableView
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(white: 0.98, alpha: 1.0)
        sampleTableView.dataSource = self;
        sampleTableView.delegate = self;
        view.addSubview(sampleTableView)
        
        let headerView = TableHeaderView(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: 450), title: "sampleimage")
        headerView.configure(image: show.profileImage, title: show.name, secondaryTitle: show.duration.runTime)
        sampleTableView.rowHeight = UITableView.automaticDimension
        sampleTableView.estimatedRowHeight = 100
        sampleTableView.tableHeaderView = headerView
        viewRespectsSystemMinimumLayoutMargins = false
        view.directionalLayoutMargins = .init(top: 0, leading: 10, bottom: 0, trailing: 10)
        sampleTableView.preservesSuperviewLayoutMargins = true
        sampleTableView.directionalLayoutMargins = .zero
        
        sampleTableView.register(SearchViewCell.self, forCellReuseIdentifier: SearchViewCell.identifier)
        
    }
    override func viewDidLayoutSubviews()
    {
        super.viewDidLayoutSubviews()
        sampleTableView.frame = view.bounds
    }
    
}
extension SeriesViewController : UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5;
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1;
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        switch indexPath.row{
            
        case 0:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: SampleTableViewCell.identifier ,for: indexPath)as? SampleTableViewCell
                    
            else{
                
                return UITableViewCell()
            }
            cell.setNeedsLayout()
            
            cell.configure(with: show.releaseDate.dayText, subtitle: show.status.name)
            return cell;
        case 1:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: DescriptionCell.identifier ,for: indexPath)as? DescriptionCell
            else{
                return UITableViewCell()
            }
            cell.setNeedsLayout()
            
            cell.configure(rate: show.rating.getRating, desc: show.description ?? "")
            return cell;
           
        case 2:
            return VideoCellRegistration()
        case 4:
            return cellRegistration()
        case 3:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: SearchViewCell.identifier, for: indexPath)as? SearchViewCell
            else{
                return UITableViewCell()
            }
            cell.configure(with: db.getShow(), controller: self.navigationController ?? UINavigationController(), tableView: UITableView())
            return cell;
        default:
            return UITableViewCell()
        }
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if(indexPath.row == 3){
            return 110
        }
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        guard let header = view as? UITableViewHeaderFooterView else{
            return
        }
        
        header.textLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        header.textLabel?.frame = CGRect(x: header.bounds.origin.x + 20, y: header.bounds.origin.y, width: 100, height: header.bounds.height)
        header.textLabel?.textColor = .white
        
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        //comment section navigation at [0,4]
        
        
    }
    
    
    
    func cellRegistration() -> UITableViewCell
    {
        let cell = UITableViewCell();
        var contentConfiguration = cell.defaultContentConfiguration()
        contentConfiguration.text = "Comments"
        contentConfiguration.textProperties.font = .systemFont(ofSize: 10, weight: .regular)
        cell.contentConfiguration = contentConfiguration
        return cell
    }
    
    func VideoCellRegistration() -> UITableViewCell
    {
        let cell = UITableViewCell();
        var contentConfiguration = cell.defaultContentConfiguration()
        contentConfiguration.image = UIImage(named: "replacement")
        contentConfiguration.imageProperties.maximumSize = CGSize(width: 50, height: 50)
        contentConfiguration.text = "Watch trailer"
        contentConfiguration.textProperties.font = .boldSystemFont(ofSize: 12)
        cell.contentConfiguration = contentConfiguration
        return cell
    }
        
}
