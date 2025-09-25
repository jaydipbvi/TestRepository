//
//  MovieView.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import SwiftUI

struct MoviesView: View {
//    @State private var movies: [Movie] = []
    @State private var pagination = PaginationState<Movie>()
    let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)


    var body: some View {
        
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(pagination.items) { movie in
                        NavigationLink(destination: MoviewTVDetailsView(item: movie)) {
                            VStack {
                                AsyncImage(url: URL(string: "\(Constants.imageBaseURLPoster)\(movie.posterPath ?? "")")) { phase in
                                    if let image = phase.image {
                                        image.resizable().scaledToFit()
                                    } else {
//                                        Color.gray
                                        Image("ic_placeholder1").resizable().scaledToFit()
                                    }
                                }
                                .aspectRatio(2/3, contentMode: .fit) // 🔹 Dynamic height
                                .cornerRadius(8)
                                .clipped()
                                Text(movie.displayTitle)
                                    .font(.headline)
                                    .lineLimit(1)
                            }
                            .onAppear {
                                if movie.id == pagination.items.last?.id {
                                    getMoviewData()
                                }
                            }
                        }
                    }
                }
                .padding()
                if pagination.isLoading {
                    HStack {
                        Spacer()
                        ProgressView()
                        Spacer()
                    }
                }
            }
            .navigationTitle("Popular Movies") // ✅ This still works
            .onAppear {
                if pagination.items.isEmpty {
                    getMoviewData()
                }
            }
            
        }
    }
    
    func getMoviewData() {
        guard pagination.canLoadMore else { return }
                pagination.isLoading = true
        APIManager.shared.fetchPopularMovies(currentPage: pagination.currentPage) { result in
            switch result {
            case .success(let response):
                DispatchQueue.main.async {
                    pagination.items.append(contentsOf: response.results)
                    pagination.totalPages = response.total_pages ?? 1
                    pagination.currentPage += 1
                }
            case .failure(let error):
                print(error)
            }
            pagination.isLoading = false
        }
    }
}

