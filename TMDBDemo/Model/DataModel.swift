//
//  DataModel.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import Foundation

//struct Movie: Codable, Identifiable {
//    let id: Int
//    let title: String?
//    let name: String?
//    let overview: String
//    let posterPath: String?
//
//    var displayTitle: String {
//        title ?? name ?? "Unknown"
//    }
//
//    enum CodingKeys: String, CodingKey {
//        case id, title, name, overview
//        case posterPath = "poster_path"
//    }
//}
//
//struct Genre: Codable, Identifiable {
//    let id: Int
//    let name: String
//}
//
//struct GenreResponse: Codable {
//    let genres: [Genre]
//}
//
//struct PagedResponse<T: Codable>: Codable {
//    let page: Int
//    let results: [T]
//}

struct PaginationState<T: Identifiable & Codable> {
    var items: [T] = []
    var currentPage: Int = 1
    var totalPages: Int = 1
    var isLoading: Bool = false
    
    var canLoadMore: Bool {
        currentPage <= totalPages && !isLoading
    }
}


// Generic paged response
struct PagedResponse<T: Codable>: Codable {
    let page: Int?
    let results: [T]
    let total_pages: Int?
    let total_results: Int?
}

struct GenreResponse: Codable {
    let genres: [Genre]
}

// Genre model
struct Genre: Codable, Identifiable {
    let id: Int
    let name: String
}

// Movie model (extended with detail fields)
struct Movie: Codable, Identifiable {
    let id: Int
    let title: String?
    let name: String?            // sometimes tv endpoints use `name`
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String?
    let firstAirDate: String?
    let originalLanguage: String?
    let voteAverage: Double?
    let voteCount: Int?
    let popularity: Double?
    let genreIDs: [Int]?         // list endpoints usually give this
    var genres: [Genre]?         // detail endpoints usually give this
    var mediaType: String?

    var displayTitle: String {
        (title ?? name) ?? "Unknown"
    }

    enum CodingKeys: String, CodingKey {
        case id, title, name, overview
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case releaseDate = "release_date"
        case firstAirDate = "first_air_date"
        case originalLanguage = "original_language"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case mediaType = "media_type"
        case popularity
        case genreIDs = "genre_ids"
        case genres
    }
}

// TVShow model (if you keep a separate type)
struct TVShow: Codable, Identifiable {
    let id: Int
    let name: String?
    let title: String?
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let firstAirDate: String?
    let releaseDate: String?
    let originalLanguage: String?
    let voteAverage: Double?
    let voteCount: Int?
    let popularity: Double?
    let genreIDs: [Int]?
    let genres: [Genre]?

    var displayTitle: String {
        (name ?? title) ?? "Unknown"
    }

    enum CodingKeys: String, CodingKey {
        case id, name, title, overview
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case firstAirDate = "first_air_date"
        case releaseDate = "release_date"
        case originalLanguage = "original_language"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case popularity
        case genreIDs = "genre_ids"
        case genres
    }
}
