import UIKit

func makeTextField(_ placeholder: String, isSecure: Bool = false, rightImageSystemName: String? = nil) -> UITextField {
    let tf = UITextField()
    tf.textColor = .assetOrange
    tf.font = .systemFont(ofSize: 14)
    tf.backgroundColor = .clear
    tf.autocapitalizationType = .none
    tf.autocorrectionType = .no
    tf.isSecureTextEntry = isSecure
    
    tf.layer.borderWidth = 1
    tf.layer.borderColor = UIColor.white.cgColor
    tf.layer.cornerRadius = 8
    
    tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
    tf.leftViewMode = .always
    tf.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
    tf.rightViewMode = .always
    
    if let name = rightImageSystemName {
        let iv = UIImageView(image: UIImage(systemName: name))
        iv.tintColor = .white
        iv.contentMode = .scaleAspectFit
        iv.frame = CGRect(x: 0, y: 0, width: 20, height: 20)
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 36, height: 36))
        iv.center = container.center
        container.addSubview(iv)
        tf.rightView = container
    }
    
    tf.attributedPlaceholder = NSAttributedString(string: placeholder, attributes: [.foregroundColor: UIColor.lightGray])
    tf.translatesAutoresizingMaskIntoConstraints = false
    return tf
}
