//
//  ImageDownloader.swift
//  TvTime
//
//  Created by Balasundar D on 29/07/25.
//

import Foundation
import UIKit
import SDWebImage
class ImageDownloader{
   
 static let instance = ImageDownloader()
    func getImageFromUrl(val : String)   -> UIImage{
        let imageView = UIImageView();
        imageView.sd_setImage(with: URL(string: val), placeholderImage: UIImage(named: "replacement"))
        return  imageView.image ?? UIImage()
        }
    func getImageFromUrl(imageUrl : String , completionHandler : @escaping (_ image : UIImage?,_ error : Error?) -> ()){
        guard let url = URL(string: imageUrl)
        else{
            return
        }
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data,
                 let image = UIImage(data: data),
            let response = response as? HTTPURLResponse,
                  response.statusCode >= 200 && response.statusCode < 300
            else{
                return
            }
            completionHandler(image,nil)
        }.resume()
    }
    
    func handleResponse(data: Data? ,response : URLResponse?) -> UIImage? {
        guard let data = data,
             let image = UIImage(data: data),
        let response = response as? HTTPURLResponse,
              response.statusCode >= 200 && response.statusCode < 300
        else{
            return nil
        }
        return image
    }
    
    func getAsyncImage(imageUrl : String) async throws -> UIImage?{
        guard let url = URL(string: imageUrl)
        else{
            return nil
        }
        do{
            let (data,response) = try await URLSession.shared.data(from: url, delegate: nil)
            return handleResponse(data: data, response: response)
        }
        catch {
            throw error
        } 
        
    }
    
    func fetchImage(imageurl : String) async -> UIImage?
    {
        return  try? await getAsyncImage(imageUrl: imageurl)
    }

}
