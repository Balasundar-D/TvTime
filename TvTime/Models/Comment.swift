//
//  Comment.swift
//  TvTime
//
//  Created by Balasundar D on 08/08/25.
//

import Foundation

struct Comment : Identifiable
{
    var id : String = UUID().uuidString
    public var userName : String
    public var comment : String
    public var likesCount : Int = 0
}
#if DEBUG
extension Comment{
    static var sampleDate = [
        Comment(userName: "user1", comment: "good", likesCount: 10),
        Comment(userName: "user2", comment: "great", likesCount: 10),
        Comment(userName: "user3", comment: "This film masterfully weaves a compelling narrative with rich, multi-dimensional characters, drawing the audience deeply into its world. The stunning cinematography and powerful performances elevate the story, making it an unforgettable cinematic experience that resonates long after the credits roll", likesCount: 10),
        Comment(userName: "user1", comment: "A captivating story with strong performances and stunning visuals. Keeps you engaged from start to finish.", likesCount: 10),
        Comment(userName: "user1", comment: "watchable one", likesCount: 10)
    ]
}
#endif

