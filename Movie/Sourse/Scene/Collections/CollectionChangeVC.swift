import UIKit

final class CollectionChangeViewController : UIViewController {
    
    private let collection: MovieCollection
    
    private var selectedIcon : String = "heart"
    
    private lazy var collectionLable : UILabel = {
        let lb = UILabel()
        lb.text = "Изменить коллекцию"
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
    
    private lazy var nameCol = createCommonShape.makeTextField(
        "Название",
        colorBorder: UIColor.borderTextFieldCollectionCreate,
        text: collection.name,
        textColor: .white
    )
    
    private let iconBg: UIView = {
        let iconBg = UIView()
        iconBg.translatesAutoresizingMaskIntoConstraints = false
        iconBg.backgroundColor = .assetOrange
        iconBg.layer.masksToBounds = true
        iconBg.layer.cornerRadius = 36
        return iconBg
    }()
    
    private let iconView: UIImageView = {
        let iconView = UIImageView()
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.tintColor = .white
        iconView.contentMode = .scaleAspectFit
        return iconView
    }()
    
    private lazy var pickIconButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Выбрать иконку", for: .normal)
        btn.setTitleColor(.assetOrange, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 14)
        btn.layer.borderColor = UIColor.white.cgColor
        btn.layer.borderWidth = 1
        btn.layer.cornerRadius = 4
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    private lazy var saveChangesButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Сохранить", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        
        button.backgroundColor = .assetOrange
        button.layer.borderWidth = 1
        button.layer.cornerRadius = 4
        
        button.addTarget(self, action: #selector(saveChanges), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private lazy var deleteChangesButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Удалить", for: .normal)
        button.setTitleColor(.assetOrange, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        
        button.layer.borderColor = UIColor.white.cgColor
        button.layer.borderWidth = 1
        button.layer.cornerRadius = 4
        
        button.addTarget(self, action: #selector(deleteCollection), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    init(collection: MovieCollection) {
        self.collection = collection
        iconView.image = UIImage(named: collection.iconName)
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
        view.addSubview(collectionLable)
        view.addSubview(backCollections)
        view.addSubview(nameCol)
        view.addSubview(iconBg)
        iconBg.addSubview(iconView)
        view.addSubview(pickIconButton)
        view.addSubview(saveChangesButton)
        view.addSubview(deleteChangesButton)
        
        
        NSLayoutConstraint.activate([
            collectionLable.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            collectionLable.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            backCollections.centerYAnchor.constraint(equalTo: collectionLable.centerYAnchor),
            backCollections.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            backCollections.widthAnchor.constraint(equalToConstant: 12),
            backCollections.heightAnchor.constraint(equalToConstant: 21),
            
            nameCol.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            nameCol.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            nameCol.topAnchor.constraint(equalTo: collectionLable.bottomAnchor, constant: 32),
            nameCol.heightAnchor.constraint(equalToConstant: 40),
            
            pickIconButton.topAnchor.constraint(equalTo: nameCol.bottomAnchor, constant: 32),
            pickIconButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 112),
            pickIconButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            pickIconButton.heightAnchor.constraint(equalToConstant: 44),
            
            iconBg.centerYAnchor.constraint(equalTo: pickIconButton.centerYAnchor),
            iconBg.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            iconBg.widthAnchor.constraint(equalToConstant: 72),
            iconBg.heightAnchor.constraint(equalToConstant: 72),
            
            iconView.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 41),
            iconView.heightAnchor.constraint(equalToConstant: 41),
            
            saveChangesButton.topAnchor.constraint(equalTo: pickIconButton.bottomAnchor, constant: 56),
            saveChangesButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            saveChangesButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            saveChangesButton.heightAnchor.constraint(equalToConstant: 44),
            
            deleteChangesButton.topAnchor.constraint(equalTo: saveChangesButton.bottomAnchor, constant: 16),
            deleteChangesButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            deleteChangesButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            deleteChangesButton.heightAnchor.constraint(equalToConstant: 44)
        ])
        
    }
    
    @objc private func saveChanges() {
        guard let name = nameCol.text else {
            showAlert(title: "Ошибка", message: "Введите название колекции!")
            return
        }
        CollectionManager.shared.editCollection(id: collection.id, newName: name, newIcon: selectedIcon)
        showAlert(message: "Данные сохранились!")
    }
    
    @objc private func deleteCollection() {
        CollectionManager.shared.deleteCollection(id: collection.id)
        showAlert(message: "Колекция успешна удалена!")
    }
    
    @objc private func back() {
        navigationController?.popViewController(animated: true)
    }
    
    private func showAlert(title: String = "Успешно", message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
        
    }
}
