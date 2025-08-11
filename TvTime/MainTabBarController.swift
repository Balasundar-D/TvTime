import UIKit

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        
        super.viewDidLoad()
        view.backgroundColor = .yellow
        let vc1 = UINavigationController(rootViewController: MovieListViewController())
        
        let vc2 = UINavigationController(rootViewController: SeriesListViewController())
        let vc3 = UINavigationController(rootViewController: SearchViewController())
        let vc4 = UINavigationController(rootViewController: ProfileViewController())
        vc1.tabBarItem.image = UIImage(systemName: "film")
        vc2.tabBarItem.image = UIImage(systemName: "tv")
       vc3.tabBarItem.image = UIImage(systemName: "magnifyingglass")
        vc4.tabBarItem.image = UIImage(systemName: "person.crop.circle.fill")
        vc1.title = "Movies"
        vc2.title = "Series"
        vc3.title = "Search"
        vc4.title = "Profile"
        tabBar.backgroundColor = .white
        tabBar.tintColor = .black
        tabBarController?.selectedViewController?.view.backgroundColor = .red
        setViewControllers([vc1,vc2,vc3,vc4], animated: true)
    }


}
