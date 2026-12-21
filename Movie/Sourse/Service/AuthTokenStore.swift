import KeychainSwift

struct AuthTokenStore {
    private let keychain = KeychainSwift()
    private let tokenKey = "AuthToken"

    func read() -> String? {
        keychain.get(tokenKey)
    }

    func save(_ token: String) {
        keychain.set(token, forKey: tokenKey)
    }

    func delete() {
        keychain.delete(tokenKey)
    }
}
