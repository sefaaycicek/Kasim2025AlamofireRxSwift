//
//  Endpoints.swift
//  Kasim2025AlamofireRxSwift
//
//  Created by Sefa Aycicek on 27.11.2025.
//

import UIKit

enum Endpoints : String {
    case searchMovies = "imdbSearchByName?query="
    case deleteMovies = "deleteImdbMovie?"
    
    private var baseUrl : String {
        return "https://api.collectapi.com/imdb/"
    }
    
    func with(query: String) -> URL {
        let path = baseUrl + self.rawValue + query
        if let url = URL(string: path) {
            return url
        }
        fatalError("hatalı url")
    }
}
