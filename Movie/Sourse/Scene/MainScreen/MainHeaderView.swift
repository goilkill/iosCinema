import UIKit
import Kingfisher

final class MainHeaderView: UIView {

    private var favoritesTitleTopConstraint: NSLayoutConstraint?
    private var favoritesCollectionTopConstraint: NSLayoutConstraint?
    private var favoritesCollectionBottomConstraint: NSLayoutConstraint?

    private var check: Bool = true

    private var favorites: [FavoritesModel] = []

    private let imageView: UIImageView = {
        let img = UIImageView()
        img.translatesAutoresizingMaskIntoConstraints = false
        img.contentMode = .scaleAspectFill
        img.clipsToBounds = true
        img.backgroundColor = .darkGray
        return img
    }()

    private let gradient = CAGradientLayer()

    private let watchButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Смотреть", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.titleLabel?.font = .boldSystemFont(ofSize: 16)
        btn.backgroundColor = .assetOrange
        btn.layer.cornerRadius = 4
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    private lazy var favoritesCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)

        let colview = UICollectionView(frame: .zero, collectionViewLayout: layout)
        colview.backgroundColor = .clear
        colview.showsHorizontalScrollIndicator = false
        colview.translatesAutoresizingMaskIntoConstraints = false
        colview.register(FavoriteMovieCell.self, forCellWithReuseIdentifier: "FavoriteMovieCell")
        colview.dataSource = self
        colview.delegate = self
        return colview
    }()

//    private let galeryTitle: UILabel = {
//        let label = UILabel()
//        label.text = "Галерея"
//        label.textColor = .assetOrange
//        label.font = .boldSystemFont(ofSize: 18)
//        label.translatesAutoresizingMaskIntoConstraints = false
//        return label
//    }()
//
//    private let favoritesTitle: UILabel = {
//        let label = UILabel()
//        label.text = "Избранное"
//        label.textColor = .assetOrange
//        label.font = .boldSystemFont(ofSize: 18)
//        label.translatesAutoresizingMaskIntoConstraints = false
//        return label
//    }()

    init() {
        super.init(frame: .zero)
        setup()
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied MainHeadVC")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradient.frame = imageView.bounds
    }

    func configure(with model: MovieMainModel) {
        guard let url = URL(string: model.headerImage) else { return }
        imageView.kf.setImage(with: url)
        setNeedsLayout()
        layoutIfNeeded()
    }

    private func setup() {
        addSubview(imageView)
        addSubview(watchButton)
//        addSubview(favoritesTitle)
//        addSubview(favoritesCollectionView)

        gradient.colors = [
            UIColor(named: "firstGradient")!.cgColor,
            UIColor(named: "secondGradient")!.cgColor
        ]
        gradient.locations = [0.0, 0.28]
        gradient.startPoint = .init(x: 0.5, y: 1)
        gradient.endPoint = .init(x: 0.5, y: 0)
        imageView.layer.addSublayer(gradient)

        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.heightAnchor.constraint(equalToConstant: 400),

            watchButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            watchButton.bottomAnchor.constraint(equalTo: imageView.bottomAnchor, constant: -63),
            watchButton.widthAnchor.constraint(equalToConstant: 160),
            watchButton.heightAnchor.constraint(equalToConstant: 44)

//            favoritesTitle.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 32),
//            favoritesTitle.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
//
//            favoritesCollectionView.topAnchor.constraint(equalTo: favoritesTitle.bottomAnchor, constant: 8),
//            favoritesCollectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
//            favoritesCollectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
//            favoritesCollectionView.heightAnchor.constraint(equalToConstant: 212)
        ])
    }

}

extension MainHeaderView: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return favorites.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "FavoriteMovieCell",
            for: indexPath) as? FavoriteMovieCell else { return UICollectionViewCell() }
        cell.configure(with: favorites[indexPath.item])
        return cell
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 120, height: 180)
    }
}
