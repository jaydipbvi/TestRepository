//
//  SearchView.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

struct SearchView: View {
    @State private var query = ""
    @State private var results: [Movie] = []
    @State private var selectedSegment = 0
    private let segments = ["Movies", "TV"]

    var body: some View {
        NavigationView {
            VStack {
                Picker("Type", selection: $selectedSegment) {
                    ForEach(0..<segments.count, id: \.self) {
                        Text(segments[$0])
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()

                TextField("Search…", text: $query, onCommit: search)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                List(results) { item in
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
                            }
                        }                        
                    }
                }
            }
            .navigationTitle("Search")
        }
    }

    private func search() {
        guard !query.isEmpty else { return }
        if selectedSegment == 0 {
            APIManager.shared.searchMovies(query: query) { result in
                switch result {
                case .success(let response):
                    DispatchQueue.main.async { self.results = response.results }
                case .failure(let error):
                    print(error)
                }
            }
        } else {
            APIManager.shared.searchTV(query: query) { result in
                switch result {
                case .success(let response):
                    DispatchQueue.main.async { self.results = response.results }
                case .failure(let error):
                    print(error)
                }
            }
        }
    }
}
