import Alamofire
import Foundation

final class AuthRequestStub {
    private let response: AFDataResponse<Data>
    private(set) var urls: [URL] = []

    init(status: Int?, result: Result<Data, AFError>) {
        let url = URL(string: "https://example.invalid")!
        let httpResponse = status.flatMap {
            HTTPURLResponse(url: url, statusCode: $0, httpVersion: nil, headerFields: nil)
        }
        response = AFDataResponse(
            request: nil,
            response: httpResponse,
            data: try? result.get(),
            metrics: nil,
            serializationDuration: 0,
            result: result
        )
    }

    func send(
        _ url: URL,
        _: [String: Any],
        completion: @escaping (AFDataResponse<Data>) -> Void
    ) {
        urls.append(url)
        completion(response)
    }
}

final class TokenStoreSpy {
    private(set) var savedTokens: [String] = []

    func save(_ token: String) {
        savedTokens.append(token)
    }
}
