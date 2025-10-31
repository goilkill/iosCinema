import UIKit


final class ProfileViewController : UIViewController {
    
    init() {
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied regVC")
    }
    
    private lazy var lable : UILabel = {
        let lb = UILabel()
        lb.textColor = .assetOrange
        lb.text = "Профиль"
        lb.font = .systemFont(ofSize: 34)
        lb.textAlignment = .center
        lb.frame = view.bounds
        return lb
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        view.addSubview(lable)
        
    }
}
