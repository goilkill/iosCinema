import UIKit
import Alamofire
import KeychainSwift

final class MovieService {
    
    var onDidLoadMovies : ((MovieMainModel) -> Void)?
    
    private let page = 1
    private var movies : MovieMainModel?
    
    private let url = "https://react-midterm.kreosoft.space/api"
    private let keyChain = KeychainSwift()

    func getMovies() {
        Task {
            await _getMovies(page: page)
        }
    }
    
    init() { }
    
    private func _getMovies(page: Int) async {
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
            encoding: JSONEncoding.default,
            headers: headers
        ).responseData { [weak self] response in
            switch response.result{
            case .success(let data):
                guard let result = response.response else {
                    return
                }
                
                switch result.statusCode {
                case 200...299:
                    do {
                        let obj = try JSONDecoder().decode(MoviePageList.self, from: data)
                        Task { [weak self] in
                            await self?.handleSuccesReq(obj)
                        }
                        print("succes")
                    } catch {
                        print("dont decoder")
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
    
    private func handleSuccesReq(_ result: MoviePageList) async {
        var result = result.movies
        let header = result.remove(at: 0)
        
        let moviesModel : MovieMainModel = .init(
            headerId: header.id,
            headerImage: header.poster,
            favorites: [],
            movies: result
        )
        
        self.movies = moviesModel
        onDidLoadMovies?(moviesModel)
    }
}

