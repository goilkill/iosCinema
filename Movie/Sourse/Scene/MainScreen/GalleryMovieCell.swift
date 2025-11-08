import UIKit
import Kingfisher

final class GalleryMovieCell: UITableViewCell {
    static let reuseID = "GalleryMovieCell"
    
    
    private lazy var spacer: UIView = {
        let lb = UIView()
        lb.backgroundColor = .clear
        lb.translatesAutoresizingMaskIntoConstraints = false
        return lb
    }()
    
    private let posterImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .boldSystemFont(ofSize: 20)
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let infoLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 14)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let genresLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 14)
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let ratingView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 16
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .boldSystemFont(ofSize: 16)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.addSubview(spacer)
        spacer.addSubview(posterImageView)
        spacer.addSubview(nameLabel)
        spacer.addSubview(infoLabel)
        spacer.addSubview(genresLabel)
        spacer.addSubview(ratingView)

        ratingView.addSubview(ratingLabel)
        
        NSLayoutConstraint.activate([
            spacer.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            spacer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            spacer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            spacer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            posterImageView.leadingAnchor.constraint(equalTo: spacer.leadingAnchor),
            posterImageView.topAnchor.constraint(equalTo: spacer.topAnchor),
            posterImageView.bottomAnchor.constraint(equalTo: spacer.bottomAnchor),
            posterImageView.widthAnchor.constraint(equalToConstant: 100),
            posterImageView.heightAnchor.constraint(equalToConstant: 144),
            
            nameLabel.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 12),
            nameLabel.topAnchor.constraint(equalTo: spacer.topAnchor, constant: 8),
            
            infoLabel.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 12),
            infoLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            
            genresLabel.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 12),
            genresLabel.topAnchor.constraint(equalTo: infoLabel.bottomAnchor, constant: 4),
            
            ratingView.bottomAnchor.constraint(equalTo: spacer.bottomAnchor),
            ratingView.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 12),
            ratingView.widthAnchor.constraint(equalToConstant: 56),
            ratingView.heightAnchor.constraint(equalToConstant: 28),
            
            ratingLabel.centerXAnchor.constraint(equalTo: ratingView.centerXAnchor),
            ratingLabel.centerYAnchor.constraint(equalTo: ratingView.centerYAnchor)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with movie: MovieElementModel) {
        guard let url = URL(string: movie.poster) else { return }
        posterImageView.kf.setImage(with: url)
        
        nameLabel.text = movie.name
        
        infoLabel.text = "\(movie.year) • \(movie.country)"
        
        let genresText = movie.genres.map { $0.name }.joined(separator: ", ")
        genresLabel.text = genresText
        
        let averageRating = calculateAverageRating(from: movie.reviews)
        ratingLabel.text = String(format: "%.1f", averageRating)
        ratingView.backgroundColor = colorForRating(averageRating)
    }
    
    private func calculateAverageRating(from reviews: [RewiewsModel]) -> Double {
        guard !reviews.isEmpty else { return 0.0 }
        let sum = reviews.reduce(0) { $0 + $1.rating }
        return Double(sum) / Double(reviews.count)
    }
    
    private func colorForRating(_ rating: Double) -> UIColor {
        if rating <= 10.0 && rating >= 7.5 {
            return .excelentMark
        }
        else if rating < 7.5 && rating >= 5.5 {
            return .goodMark
        }
        else if rating < 5.5 && rating >= 4.5 {
            return .mediumMark
        }
        else {
            return .badMark
        }
    }
}
