//
//  ApiService.swift
//  ATurkcellApi2
//
//  Created by Sefa Aycicek on 3.10.2024.
//

import UIKit
import RxAlamofire
import RxSwift
import Alamofire

protocol ApiServiceProtocol {
    func searchMovies(searchTerm : String) -> Single<MovieResponse?>
}

class ApiService : ApiServiceProtocol {
    private let manager = HTTPManager.shared
    private let encoding = JSONEncoding.default
    
    func searchMovies(searchTerm: String) -> Single<MovieResponse?> {
        let url = Endpoints.searchMovies.with(query: searchTerm)
        return self.request(methodType: .get, url: url)
    }
    
    private func request<T : Codable>(methodType : HTTPMethod, url : URL, parameters : [String : AnyObject]? = nil) -> Single<T?> {
        
        var httpHeader = HTTPHeaders()
        httpHeader.add(name: "Content-Type", value: "application/json")
        httpHeader.add(name: "authorization", value: Constants.token)
        
        let validationRange = Array(200..<400) + Array(402..<501)
        
        return manager.rx.request(methodType, url, parameters: parameters, encoding: encoding, headers: httpHeader)
            .validate(statusCode: validationRange)
            .responseString()
            .asSingle()
            .catch { error -> Single<(HTTPURLResponse, String)> in
                
                return Single.error(NSError(domain: "Lütfen yeniden giriş yapın", code: 401))
            }
            .flatMap { json -> Single<T?> in
                let jsonString = json.1
                let statusCode = json.0.statusCode
                
                guard let data = jsonString.data(using: .utf8) else { return Single.just(nil) }
                
                if statusCode == 200 {
                    do {
                        let response = try JSONDecoder().decode(T.self, from: data)
                        return Single.just(response)
                    } catch {
                        // log error
                    }
                }
                
                return Single.just(nil)
            }
    }
}


final class HTTPManager {
    static let shared: Session = {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 30
        
        return Session(configuration: configuration, interceptor: OauthHandler())
    }()
}



/*
 {
   "success": true,
   "result": {
     "Title": "Inception",
     "Year": "2010",
     "Rated": "PG-13",
     "Released": "16 Jul 2010",
     "Runtime": "148 min",
     "Genre": "Action, Adventure, Sci-Fi, Thriller",
     "Director": "Christopher Nolan",
     "Writer": "Christopher Nolan",
     "Actors": "Leonardo DiCaprio, Joseph Gordon-Levitt, Ellen Page, Tom Hardy",
     "Plot": "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.",
     "Language": "English, Japanese, French",
     "Country": "USA, UK",
     "Awards": "Won 4 Oscars. Another 152 wins & 204 nominations.",
     "Poster": "https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_SX300.jpg",
     "Ratings": [
       {
         "Source": "Internet Movie Database",
         "Value": "8.8/10"
       },
       {
         "Source": "Rotten Tomatoes",
         "Value": "87%"
       },
       {
         "Source": "Metacritic",
         "Value": "74/100"
       }
     ],
     "Metascore": "74",
     "imdbRating": "8.8",
     "imdbVotes": "1,893,414",
     "imdbID": "tt1375666",
     "Type": "movie",
     "DVD": "07 Dec 2010",
     "BoxOffice": "$292,568,851",
     "Production": "Warner Bros. Pictures",
     "Website": "N/A",
     "Response": "True"
   }
 }
 */
