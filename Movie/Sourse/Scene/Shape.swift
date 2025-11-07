import UIKit

final class createCommonShape{
    
    static func makeTextField(
        _ placeholder: String,
        isSecure: Bool = false,
        rightImageSystemName: String? = nil,
        isEnable: Bool = true,
        colorBorder: UIColor = UIColor.white,
        text: String = "",
        textColor : UIColor = .assetOrange
    ) -> UITextField {
        let tf = UITextField()
        tf.textColor = textColor
        tf.font = .systemFont(ofSize: 14)
        tf.backgroundColor = .clear
        tf.autocapitalizationType = .none
        tf.autocorrectionType = .no
        tf.isSecureTextEntry = isSecure
        tf.isEnabled = isEnable
        tf.text = text
        
        tf.layer.borderWidth = 1
        tf.layer.borderColor = colorBorder.cgColor
        tf.layer.cornerRadius = 8
        
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
        tf.leftViewMode = .always
        
        if let name = rightImageSystemName {
            let iv = UIImageView(image: UIImage(systemName: name))
            iv.tintColor = .white
            iv.contentMode = .scaleAspectFit
            iv.frame = CGRect(x: 0, y: 0, width: 20, height: 20)
            let container = UIView(frame: CGRect(x: 0, y: 0, width: 36, height: 36))
            iv.center = container.center
            container.addSubview(iv)
            tf.rightView = container
            tf.rightViewMode = .always
        }
        else{
            tf.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
            tf.rightViewMode = .always
        }
        
        tf.attributedPlaceholder = NSAttributedString(string: placeholder, attributes: [.foregroundColor: UIColor.lightGray])
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }
    
    static func makeError() -> UILabel{
        let label = UILabel()
        label.textColor = .red
        label.font = .systemFont(ofSize: 12)
        label.numberOfLines = 0
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
    
    static func makeLabel(_ text: String) -> UILabel {
        let lb = UILabel()
        lb.text = text
        lb.textColor = .lableProfile
        lb.font = .systemFont(ofSize: 16)
        lb.translatesAutoresizingMaskIntoConstraints = false
        return lb
    }
}
