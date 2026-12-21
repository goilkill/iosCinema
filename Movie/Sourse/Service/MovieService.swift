import UIKit
import Alamofire

final class MovieService {

    var onDidLoadMovies: ((MovieMainModel?) -> Void)?
    var onDidLoadNextPage: (([MovieElementModel]) -> Void)?
    var onDidLoadMovieDetails: ((MovieDetailModel) -> Void)?

    private var currentPage = 1
    private var totalPages = 1
    private var isLoading = false
    private let url = "https://react-midterm.kreosoft.space/api"
    private let tokenStore = AuthTokenStore()

    func getMovies() {
        loadPage(1)
    }

    func getNextPage() {
        guard currentPage < totalPages else { return }
        loadPage(currentPage + 1)
    }

    private func loadPage(_ page: Int) {
        guard !isLoading, let token = tokenStore.read() else { return }
        isLoading = true

        let headers: HTTPHeaders = ["Authorization": "Bearer \(token)"]
        AF.request("\(url)/movies/\(page)", headers: headers)
            .validate(statusCode: 200..<300)
            .responseDecodable(of: MoviePageList.self) { [weak self] response in
                self?.handleMoviesResponse(response.result, requestedPage: page)
            }
    }

    private func handleMoviesResponse(_ result: Result<MoviePageList, AFError>, requestedPage: Int) {
        defer { isLoading = false }

        switch result {
        case .success(let page):
            currentPage = page.pageInfo.currentPage
            totalPages = page.pageInfo.pageCount
            if requestedPage == 1 {
                showFirstPage(page.movies)
            } else {
                onDidLoadNextPage?(page.movies)
            }
        case .failure(let error):
            print("Не удалось загрузить страницу \(requestedPage): \(error.localizedDescription)")
        }
    }

    private func showFirstPage(_ movies: [MovieElementModel]) {
        guard let header = movies.first else {
            onDidLoadMovies?(nil)
            return
        }
        onDidLoadMovies?(MovieMainModel(
            headerId: header.id,
            headerImage: header.poster,
            favorites: [],
            movies: Array(movies.dropFirst())
        ))
    }

    func getMovieDetails(movieId: String) {
        guard let token = tokenStore.read() else {
            print("dont have token!")
            return
        }

        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(
            "\(url)/movies/details/\(movieId)",
            method: .get,
            headers: headers
        ).responseData { [weak self] response in
            switch response.result {
            case .success(let data):
                guard let result = response.response else {
                    return
                }

                switch result.statusCode {
                case 200...299:
                    do {
                        let movie = try JSONDecoder().decode(MovieDetailModel.self, from: data)
                        DispatchQueue.main.async {
                            self?.onDidLoadMovieDetails?(movie)
                        }
                    } catch {
                        print("dont decoder movie details: \(error)")
                    }
                case 400...499:
                    print("Client error \(result.statusCode)")
                default:
                    print("Server error \(result.statusCode)")
                }

            case .failure(let error):
                print("error - \(error)")
            }
        }
    }
}
