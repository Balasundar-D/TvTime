
import Foundation

struct Show : Identifiable{
    var name : String
    var id: String = UUID().uuidString
    var director : String
    var description : String? = nil
    var releaseDate : Date
    var duration : Int
    
    var status : Status = .none
    var profileImage : String
    var coverImage : String? = nil
    
    var category : Category = .Movie
    var rating : Double = 0
    var numOfRatings = 0
    var isAdded : Bool = false
   
   
    mutating func updateStatus(_ status : Status)
    {
        
        self.status = status
    }
    init(name: String, id: String, director: String, description: String? = nil, releaseDate: String, duration: Int, status: String, profileImage: String, coverImage: String? = nil, rating: Double, numOfRatings: Int = 0) {
        self.name = name
        self.id = id
        self.director = director
        self.description = description
        let dateFormatter = DateFormatter()
        let dateString = releaseDate
        dateFormatter.dateFormat = "yyyy-mm-dd"
            if let date = dateFormatter.date(from: dateString) {
                self.releaseDate = date
            } else {
                self.releaseDate = Date()
            }
        self.duration = duration
        if(status == Status.WatchLater.name){
            self.status = .WatchLater
        }
        else if(status == Status.WatchList.name){
            self.status = .WatchList
        }
        else if(status == Status.Watched.name){
            self.status = .Watched
        }
        else{
            self.status = .none
        }
        self.profileImage = profileImage
        self.coverImage = coverImage
        self.rating = rating
        self.numOfRatings = numOfRatings
    }
    
}
extension [Show] {
    func indexOfShow(withId id: Show.ID) -> Self.Index {
       
        guard let index = firstIndex(where: { $0.id == id }) else {
            fatalError()
        }
        
        return index
    }
}
extension Double{
    var getRating : String{
        return self.description + "/5 "
    }
}

extension Int{
    var runTime : String {
        var cnt = 0;
        var val = self
        while val >= 60
        {
            cnt+=1;
           val-=60;
        }
        return cnt.description + " hr " + val.description + " min"
    }
}

extension String: @retroactive Error {}

extension Show : Decodable {
    private enum codingKeys : String, CodingKey{
        case name
        case id
        case director
        case description
        case releaseDate
        case duration
        case profileImage
        case coverImage
        case rating
        case numOfRatings
        case category
    }
    init(from decoder: any Decoder) throws {
        
        let values = try decoder.container(keyedBy: codingKeys.self)
        let name1 = try? values.decode(String.self, forKey: .name)
        let id1 = try? values.decode(String.self, forKey: .id)
        let director1 = try? values.decode(String.self, forKey: .director)
        let description1 = try? values.decode(String.self, forKey: .description)
        let releaseDate1 = try? values.decode(String.self, forKey: .releaseDate)
        let duration1 = try? values.decode(Int.self, forKey: .duration)
        let category1 = try? values.decode(String.self, forKey: .category)
        let profileImage1 = try? values.decode(String.self, forKey: .profileImage)
        let coverImage1 = try? values.decode(String.self, forKey: .coverImage)
        let numberOfRatings1 = try? values.decode(Int.self, forKey: .numOfRatings)
        let rating1 = try? values.decode(Double.self, forKey: .rating)
      
        
        guard let name = name1,
              let id = id1,
              let director = director1,
              let description = description1,
              let releaseDate = releaseDate1,
              let category = category1,
              let profileImage = profileImage1,
            let coverImage = coverImage1,
              let rating = rating1,
              let numOfRatings = numberOfRatings1,
            let duration = duration1
        else{
            throw "errors"
        }
        self.id = id
        self.name = name
        self.director = director
        self.description = description
        let dateFormatter = DateFormatter()
        let dateString = releaseDate
        dateFormatter.dateFormat = "yyyy-mm-dd"
            if let date = dateFormatter.date(from: dateString) {
                self.releaseDate = date
            } else {
                self.releaseDate = Date()
            }
        self.duration = Int(duration)
        self.profileImage = profileImage
        self.coverImage = coverImage
        self.rating = Double(rating)
        self.numOfRatings = Int(numOfRatings)
        if(category == "Series"){
            self.category = .Show
        }
       
    }
}



