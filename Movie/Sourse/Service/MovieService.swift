import UIKit
import Alamofire
import KeychainSwift

final class MovieService {

    var onDidLoadMovies: ((MovieMainModel) -> Void)?
    var onDidLoadNextPage: (([MovieElementModel]) -> Void)?
    var onDidLoadMovieDetails: ((MovieDetailModel) -> Void)?

    private var currentPage = 1
    private var totalPages = 1
    private var isLoading = false
    private var movies: MovieMainModel?
    private let url = "https://react-midterm.kreosoft.space/api"
    private let keyChain = KeychainSwift()

    func getMovies() {
        guard !isLoading else { return }
        currentPage = 1
        Task {
            await _getMovies(page: currentPage, isFirstPage: true)
        }
    }
    func getNextPage() {
        guard !isLoading else { return }
        guard currentPage < totalPages else { return }

        let nextPage = currentPage + 1
        Task {
            await _getMovies(page: nextPage, isFirstPage: false)
        }
    }

    init() { }

    private func _getMovies(page: Int, isFirstPage: Bool) async {
        isLoading = true
        guard let token = keyChain.get("AuthToken") else {
            print("dont have token!")
            return
        }

        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(
            "\(url)/movies/\(page)",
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
                        let obj = try JSONDecoder().decode(MoviePageList.self, from: data)
                        Task { [weak self] in
                            await self?.handleSuccesReq(obj, isFirstPage: isFirstPage)
                        }
                        print("succes page \(page)")
                    } catch {
                        print("dont decoder")
                        self?.isLoading = false
                    }
                case 400...499:
                    print("Client error \(result.statusCode)")
                    self?.isLoading = false
                default:
                    print("Server error \(result.statusCode)")
                    self?.isLoading = false
                }

            case .failure(let error):
                print("error - \(error)")
                self?.isLoading = false
            }
        }
    }

    private func handleSuccesReq(_ result: MoviePageList, isFirstPage: Bool) async {
        totalPages = result.pageInfo.pageCount
        currentPage = result.pageInfo.currentPage

        var moviesArray = result.movies

        if isFirstPage {
            let header = moviesArray.remove(at: 0)

            let moviesModel: MovieMainModel = .init(
                headerId: header.id,
                headerImage: header.poster,
                favorites: [],
                movies: moviesArray
            )

            self.movies = moviesModel
            onDidLoadMovies?(moviesModel)
        } else {
            onDidLoadNextPage?(moviesArray)
        }
        isLoading = false
    }

    func getMovieDetails(movieId: String) {
        guard let token = keyChain.get("AuthToken") else {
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
