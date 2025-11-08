

struct MoviePageList: Codable{
    let movies : [MovieElementModel]
    let pageInfo: PageInfoModel
}

struct MovieElementModel: Codable {
    let id: String
    let name: String
    let poster: String
    let year: Int
    let country: String
    let genres: [GenreModel]
    let reviews: [RewiewsModel]
}

struct GenreModel: Codable {
    let id: String
    let name: String
    
}

struct RewiewsModel: Codable {
    let id: String
    let rating: Int
}

struct PageInfoModel: Codable {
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
