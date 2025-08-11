//
//  MovieViewController+Status.swift
//  TvTime
//
//  Created by Balasundar D on 21/07/25.
//


import Foundation
import UIKit
extension MovieListViewController {
    enum Section : Int,Hashable {
        case watched
        case watchNow
        case watchLater
        case title
        var name:String{
            switch self {
            case .title:
            return NSLocalizedString("Title", comment: "title")
            case .watchNow: return NSLocalizedString("Watch Now", comment: "watch now")
            case .watchLater: return NSLocalizedString("Watch Later", comment: "watch later")
            case .watched: return NSLocalizedString("Watched", comment: "watched")
            }
        }
    }
}
