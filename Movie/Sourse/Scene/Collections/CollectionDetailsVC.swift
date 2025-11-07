import UIKit

final class CollectionDetailsViewController : UIViewController {
    
    private let collection: MovieCollection
    
    private lazy var collectionLable : UILabel = {
        let lb = UILabel()
        lb.text = "Название"
        lb.textColor = .white
        lb.font = .boldSystemFont(ofSize: 16)
        lb.translatesAutoresizingMaskIntoConstraints = false
        return lb
    }()
    
    private lazy var backCollections: UIButton = {
        let btn = UIButton(type: .system)
        btn.setImage(UIImage(named: "backCollectionDetails"), for: .normal)
        btn.tintColor = .white
        btn.titleLabel?.font = .systemFont(ofSize: 24)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(back), for: .touchUpInside)
        return btn
    }()
    
    private lazy var editCollections: UIButton = {
        let btn = UIButton(type: .system)
        btn.setImage(UIImage(named: "editCollection"), for: .normal)
        btn.tintColor = .white
        btn.titleLabel?.font = .systemFont(ofSize: 24)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(edit), for: .touchUpInside)
        return btn
    }()
    
    init(collection: MovieCollection) {
        self.collection = collection
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied collectionsVC")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setup()
    }
    
    private func setup() {
        view.addSubview(backCollections)
        view.addSubview(collectionLable)
        view.addSubview(editCollections)
        
        
        NSLayoutConstraint.activate([
            collectionLable.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            collectionLable.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            backCollections.centerYAnchor.constraint(equalTo: collectionLable.centerYAnchor),
            backCollections.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            backCollections.widthAnchor.constraint(equalToConstant: 12),
            backCollections.heightAnchor.constraint(equalToConstant: 21),
            
            editCollections.centerYAnchor.constraint(equalTo: collectionLable.centerYAnchor),
            editCollections.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            editCollections.widthAnchor.constraint(equalToConstant: 20),
            editCollections.heightAnchor.constraint(equalToConstant: 20),
            
        ])
        
    }
    
    @objc private func back() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func edit() {
        navigationController?.pushViewController(CollectionChangeViewController(collection: collection), animated: true)
    }
    
}
