//
//  TVView.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

struct TVView: View {
    @State private var shows: [Movie] = []

    var body: some View {
        NavigationView {
            List(shows) { show in
                NavigationLink(destination: MoviewTVDetailsView(item: show)) {
                    HStack {
                        AsyncImage(url: URL(string: "\(Constants.imageBaseURLPoster)\(show.posterPath ?? "")")) { phase in
                            if let image = phase.image {
                                image.resizable().scaledToFit()
                            } else {
                                Color.gray
                            }
                        }
                        .frame(width: 60, height: 90)
                        .cornerRadius(6)
                        
                        VStack(alignment: .leading) {
                            Text(show.displayTitle)
                                .font(.headline)
                            Text(show.overview ?? "")
                                .font(.caption)
                                .lineLimit(3)
                        }
                    }
                }
            }
            .navigationTitle("Popular TV Shows")
            .onAppear {
                APIManager.shared.fetchPopularTV { result in
                    switch result {
                    case .success(let response):
                        DispatchQueue.main.async {
                            self.shows = response.results
                            self.shows = self.shows.map { tv in
                                var updated = tv
                                updated.mediaType = "tv"   // 👈 update here
                                return updated
                            }
                        }
                    case .failure(let error):
                        print(error)
                    }
                }
            }
        }
    }
}
