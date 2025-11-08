import UIKit
import SwiftUI

final class MainScreenViewController: UIViewController {

    private lazy var service = MovieService()
    private let headerView = MainHeaderView()
    private var movies: [MovieElementModel] = []

    private lazy var tableView: UITableView = {
        let tabv = UITableView()
        tabv.backgroundColor = .black
        tabv.separatorStyle = .none
        tabv.dataSource = self
        tabv.delegate = self
        tabv.translatesAutoresizingMaskIntoConstraints = false
        tabv.register(GalleryMovieCell.self, forCellReuseIdentifier: GalleryMovieCell.reuseID)
        tabv.rowHeight = UITableView.automaticDimension
        tabv.rowHeight = 160
        return tabv
    }()

    init() {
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

    private func bindToService() {
            service.onDidLoadMovies = { [weak self] model in
                DispatchQueue.main.async {
                    self?.headerView.configure(with: model)
                    self?.movies = model.movies
                    self?.tableView.tableHeaderView = self?.headerView
                    self?.tableView.reloadData()
                }
            }

            service.onDidLoadNextPage = { [weak self] newMovies in
                DispatchQueue.main.async {
                    guard let self = self else { return }
                    self.movies.append(contentsOf: newMovies)

                    let startIndex = self.movies.count - newMovies.count
                    let endIndex = self.movies.count - 1
                    var indexPaths: [IndexPath] = []
                    for ind in startIndex...endIndex {
                        indexPaths.append(IndexPath(row: ind, section: 0))
                    }

                    self.tableView.insertRows(at: indexPaths, with: .none)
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
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: GalleryMovieCell.reuseID,
            for: indexPath
        ) as? GalleryMovieCell else { return UITableViewCell() }
        cell.configure(with: movies[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let movie = movies[indexPath.row]
        let movieDetailView = MovieDetailView(movieId: movie.id)
        let hostingController = UIHostingController(rootView: movieDetailView)
        hostingController.navigationItem.title = movie.name

        navigationController?.pushViewController(hostingController, animated: true)
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let height = scrollView.frame.size.height

        let distanceFromBottom = contentHeight - offsetY - height

        if distanceFromBottom < height * 0.5 {
            service.getNextPage()
        }
    }
//    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//        if indexPath.item == Int(movies.count / 2) {
//            service.getNextPage()
//        }
//    }
}
