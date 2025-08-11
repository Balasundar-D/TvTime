//
//  LocalFileManager.swift
//  IMDB_clone
//
//  Created by Balasundar D on 17/07/25.
//

import Foundation
import UIKit

class LocalFileManager{
    static let instance = LocalFileManager()
    
    func saveImage(image : UIImage, name : String){
        
        guard let data = image.jpegData(compressionQuality: 1.0),
              let path = getDirectory(name: name)
        else{
            return
        }
        do{
            try data.write(to: path)
            print("saved successfully")
        }
        catch {
            print("error saving image")
        }
    }
    func getImage(name : String) -> UIImage?{
        guard let path = getDirectory(name: name)?.path(), FileManager.default.fileExists(atPath: path)
        else{
            print("no path found")
            return nil;
        }
        
        return UIImage(contentsOfFile: path)
        
    }
    func deleteImage(name : String){
        guard let path = getDirectory(name: name)
                , FileManager.default.fileExists(atPath: path.path())
        else{
            print("no path found")
            return
        }
        do{
            try FileManager.default.removeItem(at: path)
            print("successfully deleted")
        }
        catch {
            print("error in deleting the image")
        }
    }
    func getDirectory(name : String) -> URL? {
        guard let
                path = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first?.appendingPathComponent("\(name).jpeg")
        else{
            return nil
        }
        return path
    }
}
