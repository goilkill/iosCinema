import UIKit
import KeychainSwift

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        self.window = UIWindow(windowScene: windowScene)
        let keyChain = KeychainSwift()
        let token = keyChain.get("AuthToken")
        let nav: UINavigationController
        if token != nil {
            nav = UINavigationController(rootViewController: TabBarController())
        } else {
            nav = UINavigationController(rootViewController: LoginViewController())
        }
        nav.setNavigationBarHidden(true, animated: false)
        self.window?.rootViewController = nav
        self.window?.makeKeyAndVisible()
    }
}
