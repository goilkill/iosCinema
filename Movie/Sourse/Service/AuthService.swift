import Alamofire
import KeychainSwift

class AuthService{
    
    static let shared = AuthService()
    
    private let baseURL = "https://react-midterm.kreosoft.space/api"
    
    private init(){}
    
//    func login(username: String, password: String, completion: @escaping (Result<String, Error>) -> Void) {
//        
//        let loginRequest = LoginRequest(username: username, password: password)
//        
//        AF.request("\(baseURL)/login",
//                   method: .post,
//                   parameters: loginRequest,
//                   encoding: JSONEncoding.default)
//        .validate()
//        .responseDecodable(of: LoginRequest.self){ response in
//            switch response.result{
//            case .success(let  loginResponse):
//                self.keychain.set(loginRequest.token,)
//            }
//            
//        }
//    }
    
    
}
