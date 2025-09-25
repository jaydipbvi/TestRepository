//
//  TabsView.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

struct TabsView: View {
    var body: some View {
        TabView {
            MoviesView()
                .tabItem {
                    Label("Movies", systemImage: "film")
                }
            
            TVView()
                .tabItem {
                    Label("TV", systemImage: "tv")
                }
            
            TrendingView()
                .tabItem {
                    Label("Trending", systemImage: "flame")
                }
            
            SearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
            
            GenresView()
                .tabItem {
                    Label("Genres", systemImage: "list.bullet")
                }
        }
    }
}

