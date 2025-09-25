//
//  TMDBDemoApp.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

@main
struct TMDBDemoApp: App {
    
    @StateObject private var genreStore = GenreStore.shared

    init() {
        // Call once when app launches
        GenreStore.shared.loadGenres()
    }
    
    var body: some Scene {
        WindowGroup {
            TabsView()
                .environmentObject(genreStore) // inject into SwiftUI environment
        }
    }
}
