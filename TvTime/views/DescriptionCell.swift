import UIKit

class DescriptionCell: UITableViewCell {
    static let identifier = "descriptionCell"

    private let titleLabel = UILabel()
    private let logoImage = UIImageView()
    private let descriptionField = UITextView()
    private let rating = UILabel()

    private var didSetupConstraints = false

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupSubviews()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupSubviews()
    }

    private func setupSubviews() {
        contentView.addSubview(titleLabel)
        contentView.addSubview(logoImage)
        contentView.addSubview(descriptionField)
        contentView.addSubview(rating)

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        logoImage.translatesAutoresizingMaskIntoConstraints = false
        descriptionField.translatesAutoresizingMaskIntoConstraints = false
        rating.translatesAutoresizingMaskIntoConstraints = false

        
        titleLabel.font = UIFont.boldSystemFont(ofSize: 23)
        logoImage.image = UIImage(named: "TvTimeLogo")
        rating.font = UIFont.systemFont(ofSize: 19, weight: .semibold)
        
        descriptionField.font = UIFont.systemFont(ofSize: 17, weight: .light, width: .standard)
        descriptionField.isScrollEnabled = false
        descriptionField.textAlignment = .justified
       
        titleLabel.numberOfLines = 0
        rating.numberOfLines = 0

        descriptionField.isEditable = false

        setupConstraints()
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),

            logoImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 11),
            logoImage.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            logoImage.widthAnchor.constraint(equalToConstant: 20),
            logoImage.heightAnchor.constraint(equalToConstant: 20),

            rating.leadingAnchor.constraint(equalTo: logoImage.trailingAnchor, constant: 10),
            rating.centerYAnchor.constraint(equalTo: logoImage.centerYAnchor),

            descriptionField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            descriptionField.topAnchor.constraint(equalTo: logoImage.bottomAnchor, constant: 10),
            descriptionField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            descriptionField.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10)
        ])
    }

    override func updateConstraints() {
        super.updateConstraints()

        if !didSetupConstraints {
            setupConstraints()
            didSetupConstraints = true
        }
    }
    
    func configure(rate : String ,desc : String){
        titleLabel.text = "Movie Info"
        descriptionField.text = desc
        rating.text = rate
    }
}
