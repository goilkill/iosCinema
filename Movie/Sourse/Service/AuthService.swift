import Alamofire
import Foundation
import KeychainSwift


final class AuthService{
    
    static let shared = AuthService()
    private let keychain = KeychainSwift()
    private let baseURL = URL(string: "https://react-midterm.kreosoft.space/api/account")!
    
    private init() { }
    
    func registration(username: String,
                      name:String,
                      password: String,
                      email: String,
                      birthDate: Date,
                      gender: Int,
                      completion: @escaping (Result<String, Error>) -> Void) {
        
        let iso = ISO8601DateFormatter()
        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        iso.timeZone = TimeZone(secondsFromGMT: 0)
        
        let regRequest: [String: Any] = [
            "userName": username,
            "name": name,
            "password": password,
            "email": email,
            "birthDate": iso.string(from: birthDate),
            "gender": gender
        ]
        
        AF.request("\(baseURL)/register",
                   method: .post,
                   parameters: regRequest,
                   encoding: JSONEncoding.default)
        .responseData{ [weak self] response in
            switch response.result{
            case .success(let data):
                guard let result = response.response else {
                    completion(.failure(NSError(domain: "No response", code: -1)))
                    return
                }
                
                switch result.statusCode{
                case 200...299:
                    do{
                        let token = try JSONDecoder().decode(TokenModel.self, from: data)
                        self?.keychain.set(token.token, forKey: "AuthToken")
                        completion(.success(token.token))
                    }
                    catch{
                        completion(.failure(error))
                    }
                    
                case 400...499:
                    let msg = "CLient error - \(result.statusCode)"
                    completion(.failure(NSError(domain: msg, code: result.statusCode)))
                    
                default:
                    let msg = "Server error: \(result.statusCode)"
                    completion(.failure(NSError(domain: msg, code: result.statusCode)))
                }
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func login(username: String,
               password: String,
               completion: @escaping (Result<String, Error>) -> Void) {
        
        let logRequest: [String: Any] = [
            "username": username,
            "password": password
        ]
        
        AF.request(
            "\(baseURL)/login",
                   method: .post,
                   parameters: logRequest,
                   encoding: JSONEncoding.default)
        .responseData{ [weak self] response in
            switch response.result{
            case .success(let data):
                guard let result = response.response else {
                    completion(.failure(NSError(domain: "No response", code: -1)))
                    return
                }
                
                switch result.statusCode{
                case 200...299:
                    do{
                        let token = try JSONDecoder().decode(TokenModel.self, from: data)
                        self?.keychain.set(token.token, forKey: "AuthToken")
                        completion(.success(token.token))
                    }
                    catch{
                        completion(.failure(error))
                    }
                    
                case 400...499:
                    let msg = "CLient error - \(result.statusCode)"
                    completion(.failure(NSError(domain: msg, code: result.statusCode)))
                    
                default:
                    let msg = "Server error: \(result.statusCode)"
                    completion(.failure(NSError(domain: msg, code: result.statusCode)))
                }
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
