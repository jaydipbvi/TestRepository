//
//  TrendingView.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

struct TrendingView: View {
    @State private var trending: [Movie] = []

    var body: some View {
        NavigationView {
            List(trending) { item in
                NavigationLink(destination: MoviewTVDetailsView(item: item)) {
                    HStack {
                        AsyncImage(url: URL(string: "\(Constants.imageBaseURLPoster)\(item.posterPath ?? "")")) { phase in
                            if let image = phase.image {
                                image.resizable().scaledToFit()
                            } else {
                                Color.gray
                            }
                        }
                        .frame(width: 60, height: 90)
                        .cornerRadius(6)
                        
                        VStack(alignment: .leading) {
                            Text(item.displayTitle)
                                .font(.headline)
                            Text(item.overview ?? "")
                                .font(.caption)
                                .lineLimit(3)
                            Text("Type: \(item.mediaType?.firstUppercased ?? "")")
                                .font(.caption)
                                .lineLimit(3)
                        }
                    }                    
                }
            }
            .navigationTitle("Trending")
            .onAppear {
                APIManager.shared.fetchTrending { result in
                    switch result {
                    case .success(let response):
                        DispatchQueue.main.async {
                            self.trending = response.results
                        }
                    case .failure(let error):
                        print(error)
                    }
                }
            }
        }
    }
}


extension String {
    var firstUppercased: String {
        guard let first = self.first else { return self }
        return first.uppercased() + self.dropFirst()
    }
}
