import UIKit

final class CollectionCell: UITableViewCell {
    static let reuseID = "CollectionCell"

    private lazy var iconBg: UIView = {
        let iconBg = UIView()
        iconBg.translatesAutoresizingMaskIntoConstraints = false
        iconBg.backgroundColor = .assetOrange
        iconBg.layer.masksToBounds = true
        iconBg.layer.cornerRadius = 22
        return iconBg
    }()
    
    private lazy var iconView: UIImageView = {
        let iconView = UIImageView()
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.tintColor = .white
        iconView.contentMode = .scaleAspectFit
        return iconView
    }()
    
    private lazy var titleLabel: UILabel = {
        let titleLabel = UILabel()
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = .boldSystemFont(ofSize: 14)
        titleLabel.textColor = .white
        return titleLabel
    }()
    
    private lazy var accessoryImageView: UIImageView = {
        let img = UIImageView()
        img.image = .arrow
        img.contentMode = .scaleAspectFit
        img.translatesAutoresizingMaskIntoConstraints = false
        return img
    }()
    
    private lazy var spacer: UIView = {
        let lb = UIView()
        lb.backgroundColor = .clear
        lb.translatesAutoresizingMaskIntoConstraints = false
        return lb
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        backgroundColor = .clear
        contentView.backgroundColor = .clear
        selectionStyle = .none

        setup()
    }

    required init?(coder: NSCoder) { fatalError("Collection cell has not been implemented") }

    override func layoutSubviews() {
        super.layoutSubviews()
    }

    private func setup() {
        contentView.addSubview(spacer)
        spacer.addSubview(iconBg)
        spacer.addSubview(iconView)
        spacer.addSubview(titleLabel)
        spacer.addSubview(accessoryImageView)

        NSLayoutConstraint.activate([
            spacer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            spacer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            spacer.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            spacer.heightAnchor.constraint(equalToConstant: 48),
            
            iconBg.leadingAnchor.constraint(equalTo: spacer.leadingAnchor, constant: 16),
            iconBg.centerYAnchor.constraint(equalTo: spacer.centerYAnchor),
            iconBg.widthAnchor.constraint(equalToConstant: 44),
            iconBg.heightAnchor.constraint(equalToConstant: 44),

            iconView.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 22),
            iconView.heightAnchor.constraint(equalToConstant: 22),

            titleLabel.leadingAnchor.constraint(equalTo: iconBg.trailingAnchor, constant: 12),
            titleLabel.centerYAnchor.constraint(equalTo: spacer.centerYAnchor),
            
            accessoryImageView.centerYAnchor.constraint(equalTo: spacer.centerYAnchor),
            accessoryImageView.trailingAnchor.constraint(equalTo: spacer.trailingAnchor, constant: -16),
            accessoryImageView.widthAnchor.constraint(equalToConstant: 12),
            accessoryImageView.heightAnchor.constraint(equalToConstant: 21)
        ])
    }
    
    func configure(with collection: MovieCollection) {
        titleLabel.text = collection.name
        iconView.image = UIImage(named: collection.iconName)
    }
}
