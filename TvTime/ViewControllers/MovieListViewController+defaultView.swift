//
//  MovieListViewController+defaultView.swift
//  TvTime
//
//  Created by Balasundar D on 05/08/25.
//

import Foundation
import UIKit

extension MovieListViewController{
    
    func configureDefaultView() {
        label.text = "Your WatchList is Empty"
        label.frame.size = CGSize(width: 100, height: 20)
        subtitleLabel.text = "Add movies you want to watch"
        button.backgroundColor = .yellow
        button.titleLabel?.text = "Add Movies"
        defaultView.addSubview(label)
        defaultView.addSubview(subtitleLabel)
        defaultView.addSubview(image)
        defaultView.addSubview(button)
        
        image.image = UIImage(named: "default")
        image.layer.masksToBounds = true
        image.tintColor = .red
        image.backgroundColor = .black
        button.setTitle("Add Movie", for: .normal)
        button.layer.cornerRadius = 10
        button.layer.masksToBounds = true
        button.backgroundColor = .black
        button.titleLabel?.textColor = .white
        setUpConstraints()
        addGradient()
        button.addTarget(self, action: #selector(addMovies), for: .touchUpInside)
        
    }
    func setUpConstraints()
    {
        image.translatesAutoresizingMaskIntoConstraints = false
        label.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        print("inside setting up constraints")
        NSLayoutConstraint.activate([
            image.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            image.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            image.heightAnchor.constraint(equalToConstant: 150),
            image.widthAnchor.constraint(equalToConstant: 150),
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.topAnchor.constraint(equalTo: image.topAnchor, constant: -50),
            subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            subtitleLabel.topAnchor.constraint(equalTo: image.bottomAnchor, constant: 10),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 10)
 
        ])
    }
    private func addGradient(){
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor.clear.cgColor,
            UIColor.black.cgColor]
    }
    @objc func addMovies(){
        let viewController = SearchViewController()
        self.updateSnapshot()
        navigationController?.pushViewController(viewController, animated: true)
        self.shows = db.getWatchListMovies()
        collectionView.reloadData()
    }
}
