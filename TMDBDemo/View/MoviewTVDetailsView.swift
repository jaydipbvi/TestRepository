//
//  MoviewTVDetailsView.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

struct MoviewTVDetailsView: View {
    var item: Movie // You can also make a protocol or common model if you unify Movie & TV
    @EnvironmentObject var genreStore: GenreStore
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                // Backdrop Image
                if let backdropPath = item.backdropPath {
                    AsyncImage(url: URL(string: "\(Constants.imageBaseURLBackdrop)\(backdropPath)")) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFit()
                        } else {
                            Image("ic_placeholder")
                                .resizable()
                                .scaledToFill()
                        }
                    }
                    .cornerRadius(10)
                    .frame(maxWidth: .infinity,maxHeight: 200)
                    .clipped()
                }
                
                // Poster + Title
                HStack(alignment: .top, spacing: 16) {
                    AsyncImage(url: URL(string: "\(Constants.imageBaseURLPoster)\(item.posterPath ?? "")")) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFill()
                        } else {
                            Image("ic_placeholder1").resizable().scaledToFit()
                        }
                    }
                    .frame(width: 120, height: 180)
                    .cornerRadius(8)
                    .clipped()
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text(item.displayTitle)
                            .font(.title2)
                            .bold()
                        if let releaseDate = item.releaseDate {
                            Text("Release Date: \(releaseDate)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Text("Language: \(item.originalLanguage?.uppercased() ?? "")")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        Text("⭐️ \(String(format: "%.1f", item.voteAverage ?? 0.0)) / 10")
                            .font(.subheadline)
                            .foregroundColor(.yellow)
                        Text("Popularity: \(Int(item.popularity ?? 0.0))")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                
                // Overview
                VStack(alignment: .leading, spacing: 8) {
                    Text("Overview")
                        .font(.headline)
                    Text(item.overview ?? "")
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                // Genres (if already mapped in your model)
                if !getGenres(for: item).isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Genres")
                            .font(.headline)
                        Text(getGenres(for: item).map { $0.name }.joined(separator: ", "))
                                    .font(.body)
                    }
                }
                Spacer()
            }
            .padding()
        }
        .navigationTitle(item.displayTitle)
        .navigationBarTitleDisplayMode(.inline)
    }
        
    func getGenres(for item: Movie) -> [Genre] {
        if item.mediaType == "tv" {
            genreStore.tvGenres.filter { genre in
                item.genreIDs?.contains(genre.id) ?? false
            }
        } else {
            genreStore.movieGenres.filter { genre in
                item.genreIDs?.contains(genre.id) ?? false
            }
        }
    }
}

