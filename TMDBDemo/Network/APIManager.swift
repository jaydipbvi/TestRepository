//
//  APIManager.swift
//  TMDBDemo
//
//  Created by Jaydip Savaliya on 16/09/25.
//

import Foundation

class APIManager {
    static let shared = APIManager()
    private init() {}

    private func fetch<T: Codable>(
        url: URL,
        method: String = "GET",
        headers: [String: String]? = nil,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        var request = URLRequest(url: url)
        request.httpMethod = method

        // Add headers if provided
        headers?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }

        // 🌐 Debug log request
        print("🌐 API Request:")
        print("➡️ URL: \(request.url?.absoluteString ?? "")")
        print("➡️ Method: \(request.httpMethod ?? "")")
        if let headers = request.allHTTPHeaderFields {
            print("➡️ Headers: \(headers)")
        }
        if let body = request.httpBody {
            if let jsonObject = try? JSONSerialization.jsonObject(with: body, options: []),
               let prettyData = try? JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted),
               let prettyString = String(data: prettyData, encoding: .utf8) {
                print("➡️ Body JSON:\n\(prettyString)")
            } else if let bodyString = String(data: body, encoding: .utf8) {
                print("➡️ Body Raw:\n\(bodyString)")
            }
        }

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: -1, userInfo: nil)))
                return
            }

            // ⬅️ Debug log response
            if let httpResponse = response as? HTTPURLResponse {
                print("⬅️ Status Code: \(httpResponse.statusCode)")
                print("⬅️ Response Headers: \(httpResponse.allHeaderFields)")
            }

            // Pretty-print JSON response
            if let jsonObject = try? JSONSerialization.jsonObject(with: data, options: []),
               let prettyData = try? JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted),
               let prettyString = String(data: prettyData, encoding: .utf8) {
                print("⬅️ Response JSON:\n\(prettyString)")
            } else if let rawString = String(data: data, encoding: .utf8) {
                print("⬅️ Response Raw:\n\(rawString)")
            }

            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decoded))
            } catch {
                print("❌ Decoding Error: \(error)")
                completion(.failure(error))
            }
        }.resume()
    }

    func fetchPopularMovies(currentPage:Int, completion: @escaping (Result<PagedResponse<Movie>, Error>) -> Void) {
        let url = URL(string: getFinalAPIUrl(apiName: Constants.EndPoint.apiMovie) + "\(currentPage)")!
        fetch(url: url, completion: completion)
    }

    func fetchPopularTV(completion: @escaping (Result<PagedResponse<Movie>, Error>) -> Void) {
        let url = URL(string:  getFinalAPIUrl(apiName: Constants.EndPoint.apiTVShow))!
        fetch(url: url, completion: completion)
    }

    func fetchTrending(completion: @escaping (Result<PagedResponse<Movie>, Error>) -> Void) {
        let url = URL(string:  getFinalAPIUrl(apiName: Constants.EndPoint.apiTrending))!
        fetch(url: url, completion: completion)
    }

    func searchMovies(query: String, completion: @escaping (Result<PagedResponse<Movie>, Error>) -> Void) {
        let strUrl = getFinalAPIUrl(apiName: Constants.EndPoint.apiMovieSearch) + (query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!)
        let url = URL(string: strUrl)!
        fetch(url: url, completion: completion)
    }

    func searchTV(query: String, completion: @escaping (Result<PagedResponse<Movie>, Error>) -> Void) {
        let strUrl = getFinalAPIUrl(apiName: Constants.EndPoint.apiTVShowSearch) + (query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!)
        let url = URL(string: strUrl)!
        fetch(url: url, completion: completion)
    }

    func fetchMovieGenres(completion: @escaping (Result<GenreResponse, Error>) -> Void) {
        let url = URL(string: getFinalAPIUrl(apiName: Constants.EndPoint.apiMoviewGenere))!
        fetch(url: url, completion: completion)
    }

    func fetchTVGenres(completion: @escaping (Result<GenreResponse, Error>) -> Void) {
        let url = URL(string: getFinalAPIUrl(apiName: Constants.EndPoint.apiTVShowGenere))!
        fetch(url: url, completion: completion)
    }

    func fetchMoviesByGenre(genreId: Int, completion: @escaping (Result<PagedResponse<Movie>, Error>) -> Void) {
        let strUrl = getFinalAPIUrl(apiName: Constants.EndPoint.apiMoviesByGenere) + "\(genreId)"
        let url = URL(string: strUrl)!
        fetch(url: url, completion: completion)
    }
    
    func fetchTVByGenre(genreId: Int, completion: @escaping (Result<PagedResponse<Movie>, Error>) -> Void) {
        let strUrl = getFinalAPIUrl(apiName: Constants.EndPoint.apiTVShowsByGenere) + "\(genreId)"
        let url = URL(string: strUrl)!
        fetch(url: url, completion: completion)
    }
    
    private func logRequestBody(_ request: URLRequest) {
        guard let body = request.httpBody else {
            print("➡️ No Body")
            return
        }
        
        do {
            // Try to parse JSON
            let jsonObject = try JSONSerialization.jsonObject(with: body, options: [])
            let prettyData = try JSONSerialization.data(withJSONObject: jsonObject, options: [.prettyPrinted])
            
            if let prettyString = String(data: prettyData, encoding: .utf8) {
                print("➡️ Body JSON:\n\(prettyString)")
                return
            }
        } catch {
            // Not JSON or failed parsing
            if let bodyString = String(data: body, encoding: .utf8), !bodyString.isEmpty {
                print("➡️ Body Raw:\n\(bodyString)")
            } else {
                print("➡️ Body (Binary Data, \(body.count) bytes)")
            }
        }
    }
    
    func getFinalAPIUrl(apiName: String) -> String {
        return Constants.baseURL + apiName
    }

}
