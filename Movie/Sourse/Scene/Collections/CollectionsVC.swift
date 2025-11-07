import UIKit

final class CollectionViewController : UIViewController {
    
    
    
    private lazy var collectionLable : UILabel = {
        let lb = UILabel()
        lb.text = "Колекции"
        lb.textColor = .white
        lb.font = .boldSystemFont(ofSize: 16)
        lb.translatesAutoresizingMaskIntoConstraints = false
        return lb
    }()
    
    private lazy var addCollection: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("+", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 24)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(addCol), for: .touchUpInside)
        return btn
    }()
    
    private lazy var table : UITableView = {
        let table = UITableView()
        table.backgroundColor = .black
        table.separatorStyle = .none
        table.dataSource = self
        table.delegate = self
        table.translatesAutoresizingMaskIntoConstraints = false
        table.register(CollectionCell.self, forCellReuseIdentifier: CollectionCell.reuseID)
        table.rowHeight = 64
        return table
    }()
    
    
    init() {
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied collectionsVC")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        table.reloadData()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setup()
    }
    
    private func setup() {
        view.addSubview(collectionLable)
        view.addSubview(addCollection)
        view.addSubview(table)
        
        
        NSLayoutConstraint.activate([
            collectionLable.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            collectionLable.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            addCollection.centerYAnchor.constraint(equalTo: collectionLable.centerYAnchor),
            addCollection.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            table.topAnchor.constraint(equalTo: collectionLable.bottomAnchor, constant: 16),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            table.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            
        ])
        
    }
    
    @objc private func addCol() {
        navigationController?.pushViewController(CollectionCreateViewController(), animated: true)
    }
}

