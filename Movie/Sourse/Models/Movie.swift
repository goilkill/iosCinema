struct MoviePageList: nonisolated Codable, Sendable {
    let movies: [MovieElementModel]
    let pageInfo: PageInfoModel
}

struct MovieElementModel: nonisolated Codable, Sendable {
    let id: String
    let name: String
    let poster: String
    let year: Int
    let country: String
    let genres: [GenreModel]
    let reviews: [RewiewsModel]

    var averageRating: Double {
        guard !reviews.isEmpty else { return 0.0 }
        let sum = reviews.reduce(0) { $0 + $1.rating }
        return Double(sum) / Double(reviews.count)
    }
}

struct GenreModel: nonisolated Codable, Sendable {
    let id: String
    let name: String
}

struct RewiewsModel: nonisolated Codable, Sendable {
    let id: String
    let rating: Int
}

struct PageInfoModel: nonisolated Codable, Sendable {
    let pageSize: Int
    let pageCount: Int
    let currentPage: Int
}

struct MovieMainModel {
    let headerId: String
    let headerImage: String
    let favorites: [FavoritesModel]
    let movies: [MovieElementModel]
}

struct FavoritesModel {
    let id: String
    let poster: String
}

struct Config {
    let mainFilmPoster: String
    let films: [String]
}

struct MovieDetailModel: nonisolated Codable, Sendable {
    let id: String
    let name: String
    let poster: String
    let year: Int
    let country: String
    let genres: [GenreModel]
    let reviews: [ReviewDetailModel]
    let time: Int
    let tagline: String
    let description: String
    let director: String
    let budget: Int
    let fees: Int
    let ageLimit: Int
}

struct ReviewDetailModel: nonisolated Codable, Sendable {
    let id: String
    let rating: Int
    let reviewText: String
    private let isAnonymous: Bool
    let createDateTime: String
    private let author: AuthorModel

    var visibleAuthor: AuthorModel? {
        isAnonymous ? nil : author
    }
}

struct AuthorModel: nonisolated Codable, Sendable {
    let userId: String
    let nickName: String
    let avatar: String?
}
