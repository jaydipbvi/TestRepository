//
//  Constant.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import Foundation

struct Constants {
    static let apiKey = "d56814216320cd2307c128148e9095bd"
    static let baseURL = "https://api.themoviedb.org/3"
    
    static let imageBaseURLBackdrop = "https://image.tmdb.org/t/p/original"
//    "backdrop_sizes": [
//          "w300",
//          "w780",
//          "w1280",
//          "original"
//        ],
    
    static let imageBaseURLPoster = "https://image.tmdb.org/t/p/w500"
//    "poster_sizes": [
//          "w92",
//          "w154",
//          "w200",
//          "w185",
//          "w342",
//          "w500",
//          "w780",
//          "original"
//        ],
    
    struct EndPoint {
        static let apiMovie = "/movie/popular?api_key=\(apiKey)&page="
        static let apiTVShow = "/tv/popular?api_key=\(apiKey)"
        static let apiTrending = "/trending/all/day?api_key=\(apiKey)"
        static let apiMovieSearch = "/search/movie?api_key=\(apiKey)&query="
        static let apiTVShowSearch = "/search/tv?api_key=\(apiKey)&query="
        static let apiMoviewGenere = "/genre/movie/list?api_key=\(apiKey)"
        static let apiTVShowGenere = "/genre/tv/list?api_key=\(apiKey)"
        //out of requirment
        static let apiMoviesByGenere = "/discover/movie?api_key=\(apiKey)&with_genres="
        static let apiTVShowsByGenere = "/discover/tv?api_key=\(apiKey)&with_genres="
    }
}
