import Foundation

struct TokenModel: Decodable {
    let token: String
}

struct RegistrationRequest {
    let username: String
    let name: String
    let password: String
    let email: String
    let birthDate: Date
    let gender: AccountGender
}
