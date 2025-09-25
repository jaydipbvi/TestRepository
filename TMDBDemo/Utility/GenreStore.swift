//
//  GenreStore.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 17/09/25.
//

import SwiftUI

class GenreStore: ObservableObject {
    static let shared = GenreStore()  // singleton
    
    @Published var movieGenres: [Genre] = []
    @Published var tvGenres: [Genre] = []

    private init() {}

    func loadGenres() {
        // Fetch Movie Genres
        APIManager.shared.fetchMovieGenres { result in
            switch result {
            case .success(let response):
                DispatchQueue.main.async {
                    self.movieGenres = response.genres
                }
            case .failure(let error):
                print("❌ Movie Genres Error: \(error)")
            }
        }

        // Fetch TV Genres
        APIManager.shared.fetchTVGenres { result in
            switch result {
            case .success(let response):
                DispatchQueue.main.async {
                    self.tvGenres = response.genres
                }
            case .failure(let error):
                print("❌ TV Genres Error: \(error)")
            }
        }
    }
}

