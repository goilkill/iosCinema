import UIKit

final class MainScreenViewController: UIViewController{
  
    private lazy var service = MovieService()
    private let headerView = MainHeaderView()
    private var movies: [MovieElementModel] = []
    
    private lazy var tableView: UITableView = {
        let tv = UITableView()
        tv.backgroundColor = .black
        tv.separatorStyle = .none
        tv.dataSource = self
        tv.delegate = self
        tv.translatesAutoresizingMaskIntoConstraints = false
        tv.register(GalleryMovieCell.self, forCellReuseIdentifier: GalleryMovieCell.reuseID)
        tv.rowHeight = UITableView.automaticDimension
        tv.rowHeight = 160
        return tv
    }()
    
    init(){
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied MainVC")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        bindToService()
        service.getMovies()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setup()
    }
    
    private func setup() {
        view.addSubview(tableView)
                
                
        headerView.frame = CGRect(x: 0, y: 0, width: view.bounds.width, height: 440)
        tableView.tableHeaderView = headerView
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func bindToService(){
        service.onDidLoadMovies = { [weak self] model in
            DispatchQueue.main.async {
                self?.headerView.configure(with: model)
                self?.movies = model.movies
                self?.tableView.tableHeaderView = self?.headerView
                self?.tableView.reloadData()
            }
        }
    }
    
    private func showAlert(title: String = "Ошибка", message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
        
    }
}

extension MainScreenViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: GalleryMovieCell.reuseID, for: indexPath) as! GalleryMovieCell
        cell.configure(with: movies[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        navigationController?.pushViewController(MovieScreenViewController(), animated: true)
    }
}
