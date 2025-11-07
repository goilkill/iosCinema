import UIKit
import KeychainSwift
import Alamofire
final class ProfileService {
    
    static let share = ProfileService()
    private let keychain = KeychainSwift()
    private let infoURL = URL(string: "https://react-midterm.kreosoft.space/api/account/profile")!
    private let logoutURL = URL(string: "https://react-midterm.kreosoft.space/api/account/logout")!
    
    private init() { }
    
    func infoAccount(
        completion: @escaping (Result<InfoAcc, Error>) -> Void) {
            guard let token = keychain.get("AuthToken") else {
                print("dont have token!")
                return
            }
            
            let headers: HTTPHeaders = [
                "Authorization": "Bearer \(token)"
            ]
            
            AF.request(
                infoURL,
                method: .get,
                encoding: JSONEncoding.default,
                headers: headers
            ).responseData( ){ response in
                switch response.result{
                case .success(let data):
                    guard let result = response.response else {
                        return
                    }
                    
                    switch result.statusCode {
                    case 200...299:
                        do {
                            let infoAcc = try JSONDecoder().decode(InfoAcc.self, from: data)
                            completion(.success(infoAcc))
                        } catch {
                            completion(.failure(error))
                        }
                    case 400...499:
                        completion(.failure(NSError(domain: "Client error", code: result.statusCode)))
                    default:
                        completion(.failure(NSError(domain: "Server error", code: result.statusCode)))
                    }
                    
                case .failure(let error):
                    print("error - \(error)")
                }
            }
        }
    
    
    func logout(completion: @escaping (Result<String, Error>) -> Void) {
        AF.request(
            logoutURL,
            method: .post,
            encoding: JSONEncoding.default
        ).responseData( ){ response in
            switch response.result{
            case .success(_):
                guard let result = response.response else {
                    return
                }
                
                switch result.statusCode {
                case 200...299:
                    self.keychain.delete("AuthToken")
                    completion(.success("Log out complete"))
                case 400...499:
                    completion(.failure(NSError(domain: "Client error", code: result.statusCode)))
                default:
                    completion(.failure(NSError(domain: "Server error", code: result.statusCode)))
                }
                
            case .failure(let error):
                print("error - \(error)")
            }
            
        }
    }
}
    
    

    

