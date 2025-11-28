//
//  MovieEntity.swift
//  Kasim2025AlamofireRxSwift
//
//  Created by Sefa Aycicek on 27.11.2025.
//

import UIKit

class MovieResponse : Codable {
    let success : Bool
    let result : [MovieEntity]?
    
    enum CodingKeys: String, CodingKey {
        case success
        case result
    }
}

class MovieEntity: Codable {
    let title: String
    let year: String
    let imdbID: String
    let type: String
    let poster: String
    
    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case imdbID = "imdbID"
        case type = "Type"
        case poster = "Poster"
    }
}

class MovieUIModel {
    let title : String
    let year : String
    let poster : String
    
    init(title: String, year: String, poster: String) {
        self.title = title
        self.year = year
        self.poster = poster
    }
    
    init(model : MovieEntity) {
        self.title = model.title
        self.poster = model.poster
        self.year = model.year
    }
    
    var imageUri : URL? {
        return URL(string: poster)
    }
}
