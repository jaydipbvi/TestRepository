//
//  GenresView.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

struct GenresView: View {
    @EnvironmentObject var genreStore: GenreStore
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("🎬 Movie Genres")) {
                    ForEach(genreStore.movieGenres) { genre in
                        NavigationLink(destination: GenreDetailView(genre: genre)) {
                            Text(genre.name)
                        }
                    }
                }
                
                Section(header: Text("📺 TV Genres")) {
                    ForEach(genreStore.tvGenres) { genre in
                        NavigationLink(destination: GenreDetailView(genre: genre)) {
                            Text(genre.name)
                        }
                    }
                }
            }
            .navigationTitle("Genres")
        }
    }
}

