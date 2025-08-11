//
//  Status.swift
//  TvTime
//
//  Created by Balasundar D on 22/07/25.
//

import Foundation

enum Status :Int,Hashable{
    case WatchList
    case WatchLater
   case Watched
    case none
   var name : String {
        switch self{
        case .WatchList:
            return "Watch List"
        case .WatchLater:
            return "Watch Later"
        case .Watched:
            return "Watched"
        case .none:
            return "None"
        }
   
       
    }
}
