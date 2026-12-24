import Foundation
import Alamofire

final class ProfileService {

    static let share = ProfileService()
    private let tokenStore = AuthTokenStore()
    private let infoURL = URL(string: "\(APIConfiguration.baseURL)/account/profile")!
    private let logoutURL = URL(string: "\(APIConfiguration.baseURL)/account/logout")!

    private init() { }

    func infoAccount(
        completion: @escaping (Result<InfoAcc, Error>) -> Void
    ) async {
        guard let token = tokenStore.read() else {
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
        ).responseData { response in
            do {
                guard let data = try self.validatedData(from: response) else { return }
                let profile = try JSONDecoder().decode(InfoAcc.self, from: data)
                completion(.success(profile))
            } catch {
                completion(.failure(error))
            }
        }
    }

    func logout(completion: @escaping (Result<String, Error>) -> Void) {
        AF.request(
            logoutURL,
            method: .post,
            encoding: JSONEncoding.default
        ).responseData { response in
            do {
                guard try self.validatedData(from: response) != nil else { return }
                self.tokenStore.delete()
                completion(.success("Log out complete"))
            } catch {
                completion(.failure(error))
            }
        }
    }

    private func validatedData(from response: AFDataResponse<Data>) throws -> Data? {
        let data = try response.result.get()
        guard let status = response.response?.statusCode else { return nil }
        guard (200...299).contains(status) else {
            let domain = (400...499).contains(status) ? "Client error" : "Server error"
            throw NSError(domain: domain, code: status)
        }
        return data
    }
}
