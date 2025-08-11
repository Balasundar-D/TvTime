//
//  MovieJsonDecoder.swift
//  TvTime
//
//  Created by Balasundar D on 29/07/25.
//

import Foundation

class MovieJsonDecoder{
    
    static let instance = MovieJsonDecoder()
    func loadMovies(name : String) -> [Show]? {
        
        
        guard let url = Bundle.main.url(forResource: name, withExtension: "json") else {
            return nil
        }

        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let movies = try decoder.decode([Show].self, from: data)
            return movies
            
        }
        catch {
            print("Error decoding movies: \(error)")
            return nil
        }
    }
}
