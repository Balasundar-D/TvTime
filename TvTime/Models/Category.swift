//
//  Category.swift
//  TvTime
//
//  Created by Balasundar D on 25/07/25.
//

import Foundation

enum Category {
    case Movie
    case Show
    var name : String {
        switch self {
        case .Movie:
            return "Movie"
        case .Show:
            return "Show"
        }
    }
}
