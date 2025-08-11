//
//  User.swift
//  TvTime
//
//  Created by Balasundar D on 24/07/25.
//

import Foundation

struct User : Identifiable{
    var id: String = UUID().uuidString
    var name: String
    var birthYear : String
    var profileImage : String
    var coverImage : String
}
