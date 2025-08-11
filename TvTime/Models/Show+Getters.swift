//
//  Show+Getters.swift
//  TvTime
//
//  Created by Balasundar D on 31/07/25.
//

import Foundation
extension Show {
    func getId() -> String {
        return self.id
    }
    func getName() -> String{
        return self.name
    }
    func getdirector() -> String{
        return self.director
    }
    func getDescription() -> String{
        return self.description ?? ""
    }
    func getProfileImage() -> String {
        return self.profileImage
    }
    func getCategory() -> String
    {
        return self.category.name
    }
    func getRating() -> Int{
        return Int(self.rating)
    }
    func getNumOfRating() -> Int{
        return self.numOfRatings
    }
    func getDuration() -> String{
        return self.duration.description
    }
    func getReleaseDate() -> String {
        return self.releaseDate.description
    }
    func getCoverImage() -> String {
        return self.coverImage ?? ""
    }
}
