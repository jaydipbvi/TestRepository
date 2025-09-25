//
//  Untitled.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

struct GenreDetailView: View {
    let genre: Genre
    @State private var movies: [Movie] = []

    var body: some View {
        List(movies) { movie in
            NavigationLink(destination: MoviewTVDetailsView(item: movie)) {
                HStack {
                    AsyncImage(url: URL(string: "\(Constants.imageBaseURLPoster)\(movie.posterPath ?? "")")) { phase in
                        if let image = phase.image {
                            image.resizable().scaledToFit()
                        } else {
                            Color.gray
                        }
                    }
                    .frame(width: 60, height: 90)
                    .cornerRadius(6)
                    
                    VStack(alignment: .leading) {
                        Text(movie.displayTitle)
                            .font(.headline)
                        Text(movie.overview ?? "")
                            .font(.caption)
                            .lineLimit(3)
                    }
                }                
            }
        }
        .navigationTitle(genre.name)
        .onAppear {
            load()
        }
    }

    private func load() {
        APIManager.shared.fetchMoviesByGenre(genreId: genre.id) { result in
            switch result {
            case .success(let response):
                DispatchQueue.main.async {
                    self.movies = response.results
                }
            case .failure(let error):
                print("Error loading movies for genre: \(error)")
            }
        }
    }
}
