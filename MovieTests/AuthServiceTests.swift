import Alamofire
import Foundation
import XCTest
@testable import Movie

final class AuthServiceTests: XCTestCase {
    private enum Endpoint: String, CaseIterable {
        case login
        case registration = "register"
    }

    func testLoginSavesReturnedTokenOnceBeforeCompleting() {
        assertSuccess(status: 200)
    }

    func testRegistrationUsesSameResponseRulesAndSavesTokenOnce() {
        assertSuccess(status: 201, endpoint: .registration)
    }

    func testStatusJustBelowSuccessRangeDoesNotSaveToken() {
        assertFailure(status: 199, expectedCode: 199, expectedDomain: "Server error: 199")
    }

    func testLastSuccessfulStatusSavesToken() {
        assertSuccess(status: 299)
    }

    func testFirstStatusAboveSuccessRangeDoesNotSaveToken() {
        assertFailure(status: 300, expectedCode: 300, expectedDomain: "Server error: 300")
    }

    func testRejectedCredentialsDoNotSaveTokenEvenWithTokenInBody() {
        assertFailure(status: 401, expectedCode: 401, expectedDomain: "CLient error - 401")
    }

    func testClientErrorRangeBoundaries() {
        assertFailure(status: 399, expectedCode: 399, expectedDomain: "Server error: 399")
        assertFailure(status: 400, expectedCode: 400, expectedDomain: "CLient error - 400")
        assertFailure(status: 499, expectedCode: 499, expectedDomain: "CLient error - 499")
    }

    func testServerErrorDoesNotSaveTokenEvenWithTokenInBody() {
        assertFailure(status: 500, expectedCode: 500, expectedDomain: "Server error: 500")
    }

    func testMissingHTTPResponseDoesNotSaveToken() {
        assertFailure(status: nil, expectedCode: -1, expectedDomain: "No response")
    }

    func testSuccessfulResponseWithWrongTokenTypeDoesNotSaveToken() {
        assertDecodingFailure(body: Data(#"{"token":42}"#.utf8))
    }

    func testRequestFailureDoesNotSaveTokenEvenWithSuccessfulHTTPStatus() {
        let error = AFError.explicitlyCancelled
        for endpoint in Endpoint.allCases {
            let result = runFailure(endpoint, request: AuthRequestStub(status: 200, result: .failure(error)))
            XCTAssertTrue((result as? AFError)?.isExplicitlyCancelledError == true, endpoint.rawValue)
        }
    }

    private func assertSuccess(
        status: Int,
        endpoint: Endpoint = .login,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        let expectedToken = "issued-\(endpoint.rawValue)-\(status)"
        let body = Data("{\"token\":\"\(expectedToken)\"}".utf8)
        let request = AuthRequestStub(status: status, result: .success(body))
        let store = TokenStoreSpy()
        let service = AuthService(sendRequest: request.send, saveToken: store.save)
        var results: [Result<String, Error>] = []
        let completion: (Result<String, Error>) -> Void = { result in
            XCTAssertEqual(store.savedTokens, [expectedToken], file: file, line: line)
            results.append(result)
        }

        send(endpoint, using: service, completion: completion)

        XCTAssertEqual(results.count, 1, file: file, line: line)
        XCTAssertEqual(try results.first?.get(), expectedToken, file: file, line: line)
        XCTAssertEqual(store.savedTokens, [expectedToken], file: file, line: line)
        XCTAssertEqual(request.urls.map(\.lastPathComponent), [endpoint.rawValue], file: file, line: line)
    }

    private func assertFailure(
        status: Int?,
        expectedCode: Int,
        expectedDomain: String,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        for endpoint in Endpoint.allCases {
            let request = AuthRequestStub(status: status, result: .success(tokenJSON))
            let error = runFailure(endpoint, request: request, file: file, line: line)
            XCTAssertEqual((error as NSError?)?.code, expectedCode, endpoint.rawValue, file: file, line: line)
            XCTAssertEqual((error as NSError?)?.domain, expectedDomain, endpoint.rawValue, file: file, line: line)
        }
    }

    private func assertDecodingFailure(
        body: Data,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        for endpoint in Endpoint.allCases {
            let request = AuthRequestStub(status: 200, result: .success(body))
            let error = runFailure(endpoint, request: request, file: file, line: line)
            XCTAssertTrue(error is DecodingError, endpoint.rawValue, file: file, line: line)
        }
    }

    private func runFailure(
        _ endpoint: Endpoint,
        request: AuthRequestStub,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Error? {
        let store = TokenStoreSpy()
        let service = AuthService(sendRequest: request.send, saveToken: store.save)
        var results: [Result<String, Error>] = []
        send(endpoint, using: service) { results.append($0) }

        XCTAssertEqual(request.urls.map(\.lastPathComponent), [endpoint.rawValue], file: file, line: line)
        XCTAssertEqual(results.count, 1, file: file, line: line)
        XCTAssertTrue(store.savedTokens.isEmpty, file: file, line: line)
        guard case .failure(let error)? = results.first else {
            XCTFail("Ожидалась ошибка авторизации", file: file, line: line)
            return nil
        }
        return error
    }

    private func send(
        _ endpoint: Endpoint,
        using service: AuthService,
        completion: @escaping (Result<String, Error>) -> Void
    ) {
        switch endpoint {
        case .login:
            service.login(username: "viewer", password: "password", completion: completion)
        case .registration:
            let request = RegistrationRequest(
                username: "viewer", name: "Зритель", password: "password",
                email: "viewer@example.invalid", birthDate: Date(timeIntervalSince1970: 0),
                gender: .male
            )
            service.registration(request, completion: completion)
        }
    }

    private var tokenJSON: Data {
        Data(#"{"token":"issued-token"}"#.utf8)
    }
}
