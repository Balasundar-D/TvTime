//
//  SearchModel.swift
//  TvTime
//
//  Created by Balasundar D on 04/08/25.
//

import Foundation

class SearchModel{
    var db : DBManager = DBManager.instance
  
    var shows : [Show] = [];
    let movieDecoderInstance = MovieJsonDecoder.instance
   
    init() {
        
        self.shows.append(contentsOf: movieDecoderInstance.loadMovies(name : "movieList") ?? [])
        self.shows.append(contentsOf: movieDecoderInstance.loadMovies(name : "seriesList") ?? [])
        for show in shows{
            db.addToList(show: show, createdBy: "")
        }
    }
    
    func getShows(str : String) -> [Show]{
       
     
        var showList : [Show] = []
        for show in shows {
                   if(str == show.name.prefix(str.count)){
                       showList.append(show)
                   }
        }
        return showList
    }
    func wildcard(_ string: String, pattern: String) -> Bool {
        let pred = NSPredicate(format: "self LIKE %@", pattern)
        return !NSArray(object: string).filtered(using: pred).isEmpty
    }
}
