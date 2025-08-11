//
//  DBManager.swift
//  TvTime
//
//  Created by Balasundar D on 24/07/25.
//

import Foundation
import SQLite3

class DBManager{
    
    let movieDecoderInstance = MovieJsonDecoder.instance
    init(){
        db = openDatabase()
        setupDatabase()
    }
    func startSetUp() {
        createUserTable()
        createMovieTable()
        createCommentTable()
        createWatchListTable()
    }
    
    func setupDatabase(){
        var shows : [Show] = [];
       shows.append(contentsOf: movieDecoderInstance.loadMovies(name : "movieList") ?? [])
       shows.append(contentsOf: movieDecoderInstance.loadMovies(name : "seriesList") ?? [])
        for show in shows
        {
            addToList(show: show, createdBy: nil)
        }
        
       
    }
    static let instance = DBManager()
    let dataPath : String = "MyDataBase"
    var db : OpaquePointer?
    
    func openDatabase()->OpaquePointer?{
        let filePath = try! FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false).appendingPathComponent(dataPath)
        
        var db: OpaquePointer? = nil
        if sqlite3_open(filePath.path, &db) != SQLITE_OK{
            debugPrint("Cannot open DB.")
            return nil
        }
        else{
            print("DB successfully created.")
            return db
        }
    }
    
    func createMovieTable() {
        let createTableString = """
            CREATE TABLE IF NOT EXISTS Movie(
             MovieId TEXT PRIMARY KEY,
               MovieName TEXT NOT NULL,
               DirectorName TEXT NOT NULL,
               Description TEXT NOT NULL,
               ProfileImage TEXT NOT NULL,
               Category TEXT NOT NULL,
               Rating INTEGER NOT NULL,
               NoOfRating INTEGER NOT NULL,
               Duration TEXT,
               ReleaseDate TEXT,
               CoverImage Text,
               CreatedBy Text
            );
        """
        
        var createTableStatement: OpaquePointer? = nil
        
        if sqlite3_prepare_v2(db, createTableString, -1, &createTableStatement, nil) == SQLITE_OK {
            
            if sqlite3_step(createTableStatement) == SQLITE_DONE {
                print("User table is created successfully.")
            } else {
                print("User table creation failed 1.")
            }
        } else {
            print("User table creation failed. 2")
        }
        
        sqlite3_finalize(createTableStatement)
    }
    func createUserRecord(id : String ,name : String ,year : String) -> Bool{
        let insertStatementString = "INSERT INTO User(UserID, UserName, BirthYear) VALUES (?,?,?);"
        var insertStatement: OpaquePointer? = nil
        if sqlite3_prepare_v2(db, insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
            
            sqlite3_bind_text(insertStatement, 1, (id as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 2, (name as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 3, (year as NSString).utf8String, -1, nil)
            
            
            if sqlite3_step(insertStatement) == SQLITE_DONE {
                
                sqlite3_finalize(insertStatement)
                return true
            } else {
                print("first else")
                return false
            }
        } else {
            print("second else")
            return false
        }
    }
    func createUserTable() {
        let createTableString = """
            CREATE TABLE IF NOT EXISTS User(
              UserID TEXT PRIMARY KEY,
              UserName TEXT NOT NULL,
              BirthYear TEXT NOT NULL,
              ProfileImage TEXT,
              CoverImage TEXT
            );
        """
        
        var createTableStatement: OpaquePointer? = nil
        
        if sqlite3_prepare_v2(db, createTableString, -1, &createTableStatement, nil) == SQLITE_OK {
            if sqlite3_step(createTableStatement) == SQLITE_DONE {
                print("User table is created successfully.")
            } else {
                print("User table creation failed.")
            }
        } else {
            print("User table creation failed.")
        }
        
        sqlite3_finalize(createTableStatement)
    }
    func createCommentTable() {
        let createTableString = """
            CREATE TABLE IF NOT EXISTS CommentsTable(
                MovieId TEXT,
                UserId TEXT,
                Comment TEXT NOT NULL,
               PRIMARY KEY (MovieId, UserId),
                FOREIGN KEY(MovieId) REFERENCES Movie(MovieId),
              FOREIGN KEY(UserId) REFERENCES User(UserId)
            );
        """
        
        var createTableStatement: OpaquePointer? = nil
        
        if sqlite3_prepare_v2(db, createTableString, -1, &createTableStatement, nil) == SQLITE_OK {
            if sqlite3_step(createTableStatement) == SQLITE_DONE {
                print("User table is created successfully.")
            } else {
                print("User table creation failed.")
            }
        } else {
            print("User table creation failed.")
        }
        
        sqlite3_finalize(createTableStatement)
    }
    func createWatchListTable() {
        let createTableString = """
           CREATE TABLE IF NOT EXISTS StatusTable(
              MovieId TEXT,
              UserId TEXT,
             Status TEXT NOT NULL,
             PRIMARY KEY (MovieId, UserId),
              FOREIGN KEY(MovieId) REFERENCES Movie(MovieId),
            FOREIGN KEY(UserId) REFERENCES User(UserId)
           );
        """
        
        var createTableStatement: OpaquePointer? = nil
        
        if sqlite3_prepare_v2(db, createTableString, -1, &createTableStatement, nil) == SQLITE_OK {
            if sqlite3_step(createTableStatement) == SQLITE_DONE {
                print("User table is created successfully.")
            } else {
                print("User table creation failed.")
            }
        } else {
            print("User table creation failed.")
        }
        
        sqlite3_finalize(createTableStatement)
    }
    func addToWatchList(movieId : String ,userId : String , status : String) ->Bool {
        let insertStatementString = "INSERT INTO StatusTable(MovieId, UserId, Status) VALUES (?, ?, ?);"
        var insertStatement: OpaquePointer? = nil
        if sqlite3_prepare_v2(db, insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
            
            sqlite3_bind_text(insertStatement, 1, (movieId as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 2, (userId as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 3, (status as NSString).utf8String, -1, nil)
            
            
            if sqlite3_step(insertStatement) == SQLITE_DONE {
                
                sqlite3_finalize(insertStatement)
                return true
            } else {
                
                return false
            }
        } else {
            
            return false
        }
        
    }
    func addToList(show : Show , createdBy : String?) -> Bool{
        var shows : [Show] = []
        if(show.getCategory() == "Movie"){
            shows = getWatchListMovies()
        }
        else{
            shows = getWatchListShows()
        }
        let id = show.getId()
        for show in shows
        {
            if show.id == id {
                return false
            }
        }
        let name = show.getName()
        let director = show.getdirector()
        let description = show.getDescription()
        let profileImage = show.getProfileImage()
        let category = show.getCategory()
        let rating = show.getRating()
        let noOfRating = show.getNumOfRating()
        let duration = show.getDuration()
        let releaseDate = show.getReleaseDate()
        let coverImage = show.getCoverImage()
        
        let creater = createdBy ?? ""
        let querystatementString = "INSERT INTO Movie(MovieId,MovieName,DirectorName,Description,ProfileImage,Category,Rating,NoOfRating,Duration,ReleaseDate,CoverImage,CreatedBy) VALUES(?,?,?,?,?,?,?,?,?,?,?,?);"
        var insertStatement: OpaquePointer? = nil
        
        if sqlite3_prepare_v2(db, querystatementString, -1, &insertStatement, nil) == SQLITE_OK{
            sqlite3_bind_text(insertStatement, 1, (id as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 2, (name as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 3, (director as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 4, (description as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 5, (profileImage as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 6, (category as NSString).utf8String, -1, nil)
            sqlite3_bind_int(insertStatement, 7, Int32(rating))
            sqlite3_bind_int(insertStatement, 8, Int32(noOfRating))
            sqlite3_bind_text(insertStatement, 9, (duration as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 10, (releaseDate as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 11, (coverImage as NSString).utf8String, -1, nil)
            
            sqlite3_bind_text(insertStatement, 12, (creater as NSString).utf8String, -1, nil)
            
            
            
            if sqlite3_step(insertStatement) == SQLITE_DONE {
                print("User is created successfully.")
                sqlite3_finalize(insertStatement)
                if createdBy != nil{ return true}
                print("added")
                return true;//addToWatchList(movieId: id, userId: "101", status: "Watch List")
            } else {
                print("Could not add.")
                return false
            }
            
        }
        else{
            print("second else")
            return false
        }
        
        
    }
    func getWatchListShows() -> [Show]{
        var shows : [Show] = []
        let querystatementString  = "select Movie.MovieId,Movie.MovieName,Movie.DirectorName,Movie.Description,Movie.ProfileImage,Movie.Category,Movie.Rating,Movie.NoOfRating,Movie.Duration,Movie.ReleaseDate,Movie.CoverImage,StatusTable.Status from Movie INNER JOIN StatusTable on (Movie.MovieId = StatusTable.MovieId) where Movie.category = \"Show\""
        
        var queryStatement: OpaquePointer? = nil
        
        if sqlite3_prepare_v2(db, querystatementString, -1, &queryStatement, nil) == SQLITE_OK {
            while sqlite3_step(queryStatement) == SQLITE_ROW {
                let id = String(describing: String(cString: sqlite3_column_text(queryStatement, 0)))
                let name = String(describing: String(cString: sqlite3_column_text(queryStatement, 1)))
                let directorName = String(describing: String(cString: sqlite3_column_text(queryStatement, 2)))
                let description = String(describing: String(cString: sqlite3_column_text(queryStatement, 3)))
                let profileImage = String(describing: String(cString: sqlite3_column_text(queryStatement, 4)))
                let category = String(describing: String(cString: sqlite3_column_text(queryStatement, 5)))
                let Rating = sqlite3_column_int(queryStatement, 6)
                let NoOfRating = sqlite3_column_int(queryStatement, 7)
                let Duration = String(describing: String(cString: sqlite3_column_text(queryStatement, 8)))
                let ReleaseDate = String(describing: String(cString: sqlite3_column_text(queryStatement, 9)))
                let CoverImage = String(describing: String(cString: sqlite3_column_text(queryStatement, 10)))
                let status = String(describing: String(cString: sqlite3_column_text(queryStatement, 11)))
                shows.append(Show(name: name, id : id, director: directorName, description : description, releaseDate: ReleaseDate, duration: Int(Duration) ?? 0, status: status, profileImage: profileImage, coverImage : CoverImage, rating: Double(Rating) ,numOfRatings: Int(NoOfRating)))
                
            }
        }
        else{
            return shows
        }
        sqlite3_finalize(queryStatement)
        
        
        
        
        return shows
    }
    
    func getWatchListMovies() -> [Show]{
        var shows : [Show] = []
        let querystatementString  = "select Movie.MovieId,Movie.MovieName,Movie.DirectorName,Movie.Description,Movie.ProfileImage,Movie.Category,Movie.Rating,Movie.NoOfRating,Movie.Duration,Movie.ReleaseDate,Movie.CoverImage, StatusTable.Status from Movie INNER JOIN StatusTable on (Movie.MovieId = StatusTable.MovieId) where Movie.category = \"Movie\""
        
        var queryStatement: OpaquePointer? = nil
        
        if sqlite3_prepare_v2(db, querystatementString, -1, &queryStatement, nil) == SQLITE_OK {
            while sqlite3_step(queryStatement) == SQLITE_ROW {
                let id = String(describing: String(cString: sqlite3_column_text(queryStatement, 0)))
                let name = String(describing: String(cString: sqlite3_column_text(queryStatement, 1)))
                let directorName = String(describing: String(cString: sqlite3_column_text(queryStatement, 2)))
                let description = String(describing: String(cString: sqlite3_column_text(queryStatement, 3)))
                let profileImage = String(describing: String(cString: sqlite3_column_text(queryStatement, 4)))
                
                let Rating = sqlite3_column_int(queryStatement, 6)
                let NoOfRating = sqlite3_column_int(queryStatement, 7)
                let Duration = String(describing: String(cString: sqlite3_column_text(queryStatement, 8)))
                let ReleaseDate = String(describing: String(cString: sqlite3_column_text(queryStatement, 9)))
                let CoverImage = String(describing: String(cString: sqlite3_column_text(queryStatement, 10)))
                let status = String(describing: String(cString: sqlite3_column_text(queryStatement, 11)))
                shows.append(Show(name: name, id : id, director: directorName, description : description, releaseDate: ReleaseDate, duration: Int(Duration) ?? 0, status: status, profileImage: profileImage, coverImage : CoverImage, rating: Double(Rating) ,numOfRatings: Int(NoOfRating)))
            }
        }
        else{
            return shows
        }
        sqlite3_finalize(queryStatement)
        
        return shows
    }
    func deleteMovieRecords() -> Bool{
        let insertStatementString = "Delete from Movie "
        var insertStatement: OpaquePointer? = nil
        if sqlite3_prepare_v2(db, insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
            
            if sqlite3_step(insertStatement) == SQLITE_DONE {
                
                sqlite3_finalize(insertStatement)
                return deleteWatchListRecords()
            } else {
                
                return false
            }
        } else {
            
            return false
        }
    }
    func deleteWatchListRecords() -> Bool{
        let insertStatementString = "Delete from StatusTable "
        var insertStatement: OpaquePointer? = nil
        if sqlite3_prepare_v2(db, insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
            
            if sqlite3_step(insertStatement) == SQLITE_DONE {
                
                sqlite3_finalize(insertStatement)
                return true
            } else {
                
                return false
            }
        } else {
            
            return false
        }
    }
    
    func deleteMovieRecordWithId(movieId : String,userId : String) -> Bool{
        let deleteStatementString = "Delete from StatusTable where (MovieId = ? and UserId = ?)"
        var deleteStatement: OpaquePointer? = nil
        if sqlite3_prepare_v2(db, deleteStatementString, -1, &deleteStatement, nil) == SQLITE_OK {
            
            sqlite3_bind_text(deleteStatement, 1, (movieId as NSString).utf8String, -1, nil)
            sqlite3_bind_text(deleteStatement, 2, (userId as NSString).utf8String, -1, nil)
            
            
            
            if sqlite3_step(deleteStatement) == SQLITE_DONE {
                
                sqlite3_finalize(deleteStatement)
                return true
            }
            else {
                return false
            }
        }
        else {
            
            return false
        }
    }
    
    func changeStatus(movieId : String,userId : String,status : String) -> Bool{
        let updateStatementString = "UPDATE StatusTable SET Status = ? WHERE (MovieId = ? and UserId = ?)"
        var updateStatement : OpaquePointer? = nil
        if sqlite3_prepare_v2(db, updateStatementString, -1, &updateStatement, nil) == SQLITE_OK {
            sqlite3_bind_text(updateStatement, 1, (status as NSString).utf8String, -1, nil)
            sqlite3_bind_text(updateStatement, 2, (movieId as NSString).utf8String, -1, nil)
            sqlite3_bind_text(updateStatement, 3, (userId as NSString).utf8String, -1, nil)
            if sqlite3_step(updateStatement) == SQLITE_DONE {
                
                sqlite3_finalize(updateStatement)
                
                return true
                
            }
            else {
                return false
            }
            
        }
        else {
            
            return false
        }
    }
    func getMovies() -> [Show]{
        var shows : [Show] = []
        let querystatementString  = "select Movie.MovieId,Movie.MovieName,Movie.DirectorName,Movie.Description,Movie.ProfileImage,Movie.Category,Movie.Rating,Movie.NoOfRating,Movie.Duration,Movie.ReleaseDate,Movie.CoverImage,StatusTable.Status from Movie LEFT JOIN StatusTable on (Movie.MovieId = StatusTable.MovieId) where Movie.category = \"Movie\""
        
        var queryStatement: OpaquePointer? = nil
        
        guard sqlite3_prepare_v2(db, querystatementString, -1, &queryStatement, nil) == SQLITE_OK else {
            sqlite3_finalize(queryStatement)
            return shows
        }
        
        while sqlite3_step(queryStatement) == SQLITE_ROW {
            func textColumn(_ idx: Int32) -> String? {
                if let c = sqlite3_column_text(queryStatement, idx) {
                    return String(cString: c)
                } else {
                    return nil
                }
            }
            let id            = textColumn(0) ?? ""
            let name          = textColumn(1) ?? ""
            let directorName  = textColumn(2) ?? ""
            let description   = textColumn(3) ?? ""
            let profileImage  = textColumn(4) ?? ""
            let rating        = Double(sqlite3_column_int(queryStatement, 6))
            let noOfRating    = Int(sqlite3_column_int(queryStatement, 7))
            let duration      = textColumn(8) ?? ""
            let releaseDate   = textColumn(9) ?? ""
            let coverImage    = textColumn(10) ?? ""
            let status        = textColumn(11) ?? ""
            
            shows.append(Show(name: name, id : id, director: directorName, description : description, releaseDate: releaseDate, duration: Int(duration) ?? 0, status: status, profileImage: profileImage, coverImage : coverImage, rating: Double(rating) ,numOfRatings: Int(noOfRating)))
            
        }
        
        
        sqlite3_finalize(queryStatement)
        
        return shows
    }
    func getShow() -> [Show]{
        var shows : [Show] = []
        let querystatementString  = "select Movie.MovieId,Movie.MovieName,Movie.DirectorName,Movie.Description,Movie.ProfileImage,Movie.Category,Movie.Rating,Movie.NoOfRating,Movie.Duration,Movie.ReleaseDate,Movie.CoverImage,StatusTable.Status from Movie LEFT JOIN StatusTable on (Movie.MovieId = StatusTable.MovieId) where Movie.category = \"Show\""
        
        var queryStatement: OpaquePointer? = nil
        
        guard sqlite3_prepare_v2(db, querystatementString, -1, &queryStatement, nil) == SQLITE_OK else {
            sqlite3_finalize(queryStatement)
            return shows
        }
        
        while sqlite3_step(queryStatement) == SQLITE_ROW {
            func textColumn(_ idx: Int32) -> String? {
                if let c = sqlite3_column_text(queryStatement, idx) {
                    return String(cString: c)
                } else {
                    return nil
                }
            }
            let id            = textColumn(0) ?? ""
            let name          = textColumn(1) ?? ""
            let directorName  = textColumn(2) ?? ""
            let description   = textColumn(3) ?? ""
            let profileImage  = textColumn(4) ?? ""
            let rating        = Double(sqlite3_column_int(queryStatement, 6))
            let noOfRating    = Int(sqlite3_column_int(queryStatement, 7))
            let duration      = textColumn(8) ?? ""
            let releaseDate   = textColumn(9) ?? ""
            let coverImage    = textColumn(10) ?? ""
            let status        = textColumn(11) ?? ""
            
            shows.append(Show(name: name, id : id, director: directorName, description : description, releaseDate: releaseDate, duration: Int(duration) ?? 0, status: status, profileImage: profileImage, coverImage : coverImage, rating: Double(rating) ,numOfRatings: Int(noOfRating)))
            
        }
        
        
        sqlite3_finalize(queryStatement)
        
        return shows
    }
 

    func filterMovies(str : String) -> [Show]{
        var shows: [Show] = []
        let query = "select Movie.MovieId,Movie.MovieName,Movie.DirectorName,Movie.Description,Movie.ProfileImage,Movie.Category,Movie.Rating,Movie.NoOfRating,Movie.Duration,Movie.ReleaseDate,Movie.CoverImage,StatusTable.Status from Movie LEFT JOIN StatusTable on (Movie.MovieId = StatusTable.MovieId) where MovieName LIKE ?"
        var stmt: OpaquePointer? = nil

        if sqlite3_prepare_v2(db, query, -1, &stmt, nil) == SQLITE_OK {
         
          let pattern = "%\(str)%"
          
          let SQLITE_TRANSIENT = unsafeBitCast(-1, to: sqlite3_destructor_type.self)
          sqlite3_bind_text(stmt, 1, (pattern as NSString).utf8String, -1, SQLITE_TRANSIENT)

          while sqlite3_step(stmt) == SQLITE_ROW {
            func textCol(_ idx: Int32) -> String? {
              guard let c = sqlite3_column_text(stmt, idx) else { return nil }
              return String(cString: c)
            }

            let id           = textCol(0) ?? ""
            let name         = textCol(1) ?? ""
            let directorName = textCol(2) ?? ""
            let description  = textCol(3) ?? ""
            let profileImage = textCol(4) ?? ""
            let rating       = Double(sqlite3_column_int(stmt, 6))
            let noOfRating   = Int(sqlite3_column_int(stmt, 7))
            let duration     = Int(textCol(8) ?? "") ?? 0
            let releaseDate  = textCol(9) ?? ""
            let coverImage   = textCol(10) ?? ""
            let status       = textCol(11) ?? ""

            shows.append(Show(
              name: name,
              id: id,
              director: directorName,
              description: description,
              releaseDate: releaseDate,
              duration: duration,
              status: status,
              profileImage: profileImage,
              coverImage: coverImage,
              rating: rating,
              numOfRatings: noOfRating
            ))
          }
        }
        sqlite3_finalize(stmt)
        return shows
        
    }
    
    
    
    
}
