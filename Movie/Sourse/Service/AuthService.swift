import Alamofire
import Foundation

final class AuthService {

    static let shared = AuthService()
    private let tokenStore = AuthTokenStore()
    private let baseURL = URL(string: "\(APIConfiguration.baseURL)/account")!

    private init() { }

    func registration(_ request: RegistrationRequest,
                      completion: @escaping (Result<String, Error>) -> Void) {

        let iso = ISO8601DateFormatter()
        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        iso.timeZone = TimeZone(secondsFromGMT: 0)

        let regRequest: [String: Any] = [
            "userName": request.username,
            "name": request.name,
            "password": request.password,
            "email": request.email,
            "birthDate": iso.string(from: request.birthDate),
            "gender": request.gender.rawValue
        ]

        sendAuthRequest(path: "register", parameters: regRequest, completion: completion)
    }

    func login(username: String,
               password: String,
               completion: @escaping (Result<String, Error>) -> Void) {

        let logRequest: [String: Any] = [
            "username": username,
            "password": password
        ]

        sendAuthRequest(path: "login", parameters: logRequest, completion: completion)
    }

    private func sendAuthRequest(
        path: String,
        parameters: [String: Any],
        completion: @escaping (Result<String, Error>) -> Void
    ) {
        AF.request(
            baseURL.appendingPathComponent(path),
            method: .post,
            parameters: parameters,
            encoding: JSONEncoding.default
        ).responseData { response in
            completion(Result { try self.decodeAndSaveToken(from: response) })
        }
    }

    private func decodeAndSaveToken(from response: AFDataResponse<Data>) throws -> String {
        let data = try response.result.get()
        guard let status = response.response?.statusCode else {
            throw NSError(domain: "No response", code: -1)
        }
        guard (200...299).contains(status) else {
            let message = (400...499).contains(status)
                ? "CLient error - \(status)"
                : "Server error: \(status)"
            throw NSError(domain: message, code: status)
        }

        let token = try JSONDecoder().decode(TokenModel.self, from: data).token
        tokenStore.save(token)
        return token
    }
}
