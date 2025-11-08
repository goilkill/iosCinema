import UIKit

final class CreateCommonShape {

    static func makeTextField(
        _ placeholder: String,
        isSecure: Bool = false,
        rightImageSystemName: String? = nil,
        isEnable: Bool = true,
        colorBorder: UIColor = UIColor.white,
        text: String = "",
        textColor: UIColor = .assetOrange
    ) -> UITextField {
        let textfield = UITextField()
        textfield.textColor = textColor
        textfield.font = .systemFont(ofSize: 14)
        textfield.backgroundColor = .clear
        textfield.autocapitalizationType = .none
        textfield.autocorrectionType = .no
        textfield.isSecureTextEntry = isSecure
        textfield.isEnabled = isEnable
        textfield.text = text

        textfield.layer.borderWidth = 1
        textfield.layer.borderColor = colorBorder.cgColor
        textfield.layer.cornerRadius = 8

        textfield.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
        textfield.leftViewMode = .always

        if let name = rightImageSystemName {
            let img = UIImageView(image: UIImage(systemName: name))
            img.tintColor = .white
            img.contentMode = .scaleAspectFit
            img.frame = CGRect(x: 0, y: 0, width: 20, height: 20)
            let container = UIView(frame: CGRect(x: 0, y: 0, width: 36, height: 36))
            img.center = container.center
            container.addSubview(img)
            textfield.rightView = container
            textfield.rightViewMode = .always
        } else {
            textfield.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
            textfield.rightViewMode = .always
        }

        textfield.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [.foregroundColor: UIColor.lightGray]
        )
        textfield.translatesAutoresizingMaskIntoConstraints = false
        return textfield
    }

    static func makeError() -> UILabel {
        let label = UILabel()
        label.textColor = .red
        label.font = .systemFont(ofSize: 12)
        label.numberOfLines = 0
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }

    static func makeLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.textColor = .lableProfile
        label.font = .systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
}
