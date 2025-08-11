//
//  AddFormController.swift
//  TvTime
//
//  Created by Balasundar D on 07/08/25.
//

import UIKit
import Foundation
class FormViewController: UIViewController,UIImagePickerControllerDelegate, UINavigationControllerDelegate, UITextViewDelegate {
    
    let nameField = UITextField()
    let directorField = UITextField()
    let duration = UITextField()
    let formStackView = UIStackView()
    let imagePicker = UIImagePickerController()
    let button = UIButton()
    let profileImage : UIImageView = UIImageView()
    let descriptionField = UITextView()
    var textViewHeightConstraint: NSLayoutConstraint!
    var descriptionLabel = UILabel()
    let datePicker = UIDatePicker()
    let dateLabel = UILabel()
    let coverView  = UIView()
    let scrollView = UIScrollView()
    let contentView = UIView()

     let coverimage = UIImageView()
     let coverimageLabel = UILabel()
     let coverImageButton = UIButton()
    override func viewDidLoad() {
        view.backgroundColor = UIColor(white: 0.92, alpha: 1.0)
        super.viewDidLoad()
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .done, target: self, action: #selector(didPressDone(_:)))
        navigationItem.title = "ADD"
        profileImage.image = UIImage(systemName: "person.circle.fill")
        profileImage.tintColor = .darkGray
        
        imagePicker.delegate = self
        button.addTarget(self, action: #selector(didPressAdd), for: .touchUpInside)
        setupScrollView()
        setupForm()
    }
    func setupScrollView()
    {
        view.addSubview(scrollView)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        scrollView.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, multiplier: 1.0)
            
        ])
    }
    func setupForm(){
        imagePicker.sourceType = .photoLibrary
        imagePicker.allowsEditing = true
        nameField.placeholder = "Title"
        directorField.placeholder = "Director Name"
        duration.placeholder = "Duration"
        button.setTitle("ADD IMAGE", for: .normal)
        nameField.borderStyle = .roundedRect
        directorField.borderStyle = .roundedRect
        duration.borderStyle = .roundedRect
        formStackView.addArrangedSubview(nameField)
        formStackView.addArrangedSubview(directorField)
        formStackView.addArrangedSubview(duration)
        descriptionField.isScrollEnabled = false
        profileImage.layer.borderColor = UIColor.black.cgColor
        descriptionField.backgroundColor = .white
        descriptionLabel.text = "Movie Info"
        descriptionLabel.font = UIFont.boldSystemFont(ofSize: 15)
        descriptionField.isEditable = true
        dateLabel.text = "Release Date"
        dateLabel.font = UIFont.boldSystemFont(ofSize: 15)
        contentView.addSubview(formStackView)
        contentView.addSubview(profileImage)
        contentView.addSubview(button)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(descriptionField)
       contentView.addSubview(dateLabel)
       contentView.addSubview(datePicker)
        contentView.addSubview(coverImageButton)
        coverImageButton.addSubview(coverimage)
        coverImageButton.addSubview(coverimageLabel)
        textViewHeightConstraint = descriptionField.heightAnchor.constraint(equalToConstant: 75)
      textViewHeightConstraint.isActive = true
        descriptionField.delegate = self
        coverImageButton.addTarget(self, action: #selector(addCover), for: .touchUpInside)
        setupConstraints()
    }
    func setupConstraints(){
        for view in formStackView.arrangedSubviews
        {
            view.layer.borderColor = UIColor.gray.cgColor
            view.layer.borderWidth = 0.5
        }
        formStackView.axis = .vertical
        coverimage.image = UIImage(named : "replacement")
       coverimageLabel.text = "Add Cover Image"
       
       
        coverImageButton.contentMode = .scaleAspectFit
       
        coverImageButton.backgroundColor = .white
        formStackView.isLayoutMarginsRelativeArrangement = .random()
        formStackView.alignment = .fill
        profileImage.layer.cornerRadius = profileImage.frame.size.width / 2
        profileImage.clipsToBounds = true
        formStackView.distribution = .fillEqually
        formStackView.backgroundColor = .white
        button.backgroundColor = .darkGray
        button.layer.cornerRadius = 12
        button.layer.masksToBounds = true
        datePicker.preferredDatePickerStyle = .wheels
        datePicker.calendar = .autoupdatingCurrent
        datePicker.datePickerMode = .date
        datePicker.backgroundColor = .white
        
        formStackView.translatesAutoresizingMaskIntoConstraints = false
        profileImage.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        descriptionField.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        datePicker.translatesAutoresizingMaskIntoConstraints = false

       coverimageLabel.translatesAutoresizingMaskIntoConstraints = false
      coverimage.translatesAutoresizingMaskIntoConstraints = false
        coverImageButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
           
            profileImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 45),
            profileImage.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            button.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            button.topAnchor.constraint(equalTo: profileImage.bottomAnchor, constant: 20),
            button.widthAnchor.constraint(equalToConstant: 110),
            button.heightAnchor.constraint(equalToConstant: 30),
            formStackView.topAnchor.constraint(equalTo: button.bottomAnchor, constant: 20),
            formStackView.leadingAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.leadingAnchor, constant: 0),
            formStackView.trailingAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.trailingAnchor, constant: 0),
            formStackView.heightAnchor.constraint(equalToConstant: 150),
            profileImage.heightAnchor.constraint(equalToConstant: 100),
            profileImage.widthAnchor.constraint(equalToConstant: 75),
            
            descriptionLabel.topAnchor.constraint(equalTo: formStackView.bottomAnchor, constant: 25),
            descriptionField.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 3),
            descriptionField.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 1),
            descriptionField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0),
            dateLabel.topAnchor.constraint(equalTo: descriptionField.bottomAnchor, constant: 25),
            dateLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0),
            datePicker.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 3),
            datePicker.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0),
            datePicker.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 1.0),
            datePicker.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.07),

            coverImageButton.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 1.0),
            coverImageButton.heightAnchor.constraint(equalToConstant: 100),
            coverImageButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0),
            coverImageButton.topAnchor.constraint(equalTo: datePicker.bottomAnchor, constant: 25),
            coverimage.heightAnchor.constraint(equalToConstant: 50),
            coverimage.widthAnchor.constraint(equalToConstant: 50),
            coverimage.topAnchor.constraint(equalTo: coverImageButton.topAnchor, constant: 10),
            coverimage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 2),
            coverimageLabel.topAnchor.constraint(equalTo: coverImageButton.topAnchor, constant: 10),
            coverimageLabel.leadingAnchor.constraint(equalTo: coverimage.trailingAnchor, constant: 10)
        ])
        
    }
    @objc func didPressAdd()
    {
        print("entered press")
        present(imagePicker, animated: true, completion: nil)
    }
    
    func textViewDidChange(_ textView: UITextView) {
       
        let size = textView.sizeThatFits(CGSize(width: textView.frame.width, height: CGFloat.greatestFiniteMagnitude))
             textViewHeightConstraint.constant = size.height
             view.layoutIfNeeded()
       
    }
    
    @objc func didPressDone(_ sender: UIBarButtonItem)
    {
       
    }
    @objc func addCover(){
        print("inside cover image")
    }
}

