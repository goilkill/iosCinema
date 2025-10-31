import UIKit

final class CollectionViewController : UIViewController {
    
    init() {
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied regVC")
    }
    
    private lazy var lable : UILabel = {
        let lb = UILabel()
        lb.textColor = .assetOrange
        lb.text = "Коллекции"
        lb.font = .systemFont(ofSize: 34)
        lb.frame = view.bounds
        lb.textAlignment = .center
        return lb
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        view.addSubview(lable)
        
        
    }
}

