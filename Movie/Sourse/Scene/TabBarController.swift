import UIKit


final class TabBarController : UITabBarController {
    
    
    init() {
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied regVC")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }
    
    private func setup() {
        tabBar.backgroundColor = .colorTabBar
        tabBar.tintColor = .assetOrange
        tabBar.unselectedItemTintColor = .unselectedTabBar
        tabBar.itemPositioning = .fill
        
        
        let homeVC = MainScreenViewController()
        let colectionVC = CollectionViewController()
        let profileVC = ProfileViewController()
        
        homeVC.tabBarItem = UITabBarItem(
            title: "Главное",
            image: .homeTabBar,
            selectedImage: .homeSelectTabBar)
        
        colectionVC.tabBarItem = UITabBarItem(
            title: "Коллекции",
            image: .colectTabBar,
            selectedImage: .colectSelectTabBar)
        
        profileVC.tabBarItem = UITabBarItem(
            title: "Профиль",
            image: .profileTabBar,
            selectedImage: .profileSelectTabBar)
        
        viewControllers = [homeVC, colectionVC, profileVC]
    }
}

