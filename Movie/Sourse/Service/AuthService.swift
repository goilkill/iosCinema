import Alamofire
import Foundation

final class AuthService {

    typealias SendRequest = (URL, [String: Any], @escaping (AFDataResponse<Data>) -> Void) -> Void

    static let shared = AuthService(
        sendRequest: { url, parameters, completion in
            AF.request(url, method: .post, parameters: parameters, encoding: JSONEncoding.default)
                .responseData { response in completion(response) }
        },
        saveToken: AuthTokenStore().save
    )

    private let sendRequest: SendRequest
    private let saveToken: (String) -> Void
    private let baseURL = URL(string: "\(APIConfiguration.baseURL)/account")!

    init(sendRequest: @escaping SendRequest, saveToken: @escaping (String) -> Void) {
        self.sendRequest = sendRequest
        self.saveToken = saveToken
    }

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
        sendRequest(baseURL.appendingPathComponent(path), parameters) { response in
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
        saveToken(token)
        return token
    }
}
