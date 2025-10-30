
struct LoginRequest: Codable {
    let username: String
    let password: String
}

struct TokenResponse: Decodable, Sendable {
    let token: String
}
