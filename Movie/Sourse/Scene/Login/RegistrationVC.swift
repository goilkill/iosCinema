import UIKit

final class RegistrationViewController: UIViewController {
    private let accentColor = UIColor(red: 253/255, green: 112/255, blue: 61/255, alpha: 1)
    
    private lazy var scrollView: UIScrollView = {
        let view = UIScrollView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.keyboardDismissMode = .interactive
        return view
    }()
    
    private lazy var contentView: UIView = {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()
    
    private lazy var logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = .logo
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private lazy var titleLabel: UILabel = {
        let l = UILabel()
        l.text = "Регистрация"
        l.textColor = accentColor
        l.font = .boldSystemFont(ofSize: 28)
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()
    
    private func makeTextField(_ placeholder: String, isSecure: Bool = false, rightImageSystemName: String? = nil) -> UITextField {
        let tf = UITextField()
        tf.textColor = accentColor
        tf.font = .systemFont(ofSize: 16)
        tf.borderStyle = .none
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
        tf.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return tf
    }
    
    private lazy var loginTF = makeTextField("Логин")
    private lazy var emailTF = makeTextField("Email")
    private lazy var nameTF = makeTextField("Имя")
    private lazy var passwordTF = makeTextField("Пароль", isSecure: true)
    private lazy var confirmTF = makeTextField("Подтвердите пароль", isSecure: true)
    private lazy var birthdayTF = makeTextField("Дата рождения", rightImageSystemName: "calendar")
    
    private lazy var genderControl: UISegmentedControl = {
        let sc = UISegmentedControl(items: ["Мужчина", "Женщина"])
        sc.selectedSegmentIndex = 0
        sc.selectedSegmentTintColor = .clear
        sc.backgroundColor = .clear
        sc.setTitleTextAttributes([.foregroundColor: accentColor, .font: UIFont.systemFont(ofSize: 16)], for: .normal)
        sc.layer.borderWidth = 1
        sc.layer.borderColor = UIColor.white.cgColor
        sc.layer.cornerRadius = 8
        sc.translatesAutoresizingMaskIntoConstraints = false
        sc.heightAnchor.constraint(equalToConstant: 40).isActive = true
        return sc
    }()
    
    private lazy var registerButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Зарегистрироваться", for: .normal)
        b.setTitleColor(accentColor, for: .normal)
        b.titleLabel?.font = .boldSystemFont(ofSize: 18)
        b.backgroundColor = .clear
        b.layer.borderWidth = 1
        b.layer.borderColor = UIColor.white.cgColor
        b.layer.cornerRadius = 8
        b.translatesAutoresizingMaskIntoConstraints = false
        b.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return b
    }()
    
    private lazy var alreadyButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("У меня уже есть аккаунт", for: .normal)
        b.setTitleColor(accentColor, for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 16)
        b.addTarget(self, action: #selector(backToLogin), for: .touchUpInside)
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()
    
    private lazy var stack: UIStackView = {
        let s = UIStackView(arrangedSubviews: [loginTF, emailTF, nameTF, passwordTF, confirmTF, birthdayTF, genderControl])
        s.axis = .vertical
        s.spacing = 16
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setup()
    }
    
    private func setup() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(logoImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(stack)
        contentView.addSubview(registerButton)
        contentView.addSubview(alreadyButton)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            logoImageView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 24),
            logoImageView.widthAnchor.constraint(equalToConstant: 160),
            logoImageView.heightAnchor.constraint(equalToConstant: 108),
            
            titleLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            
            stack.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            
            registerButton.topAnchor.constraint(equalTo: stack.bottomAnchor, constant: 28),
            registerButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            registerButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            
            alreadyButton.topAnchor.constraint(equalTo: registerButton.bottomAnchor, constant: 16),
            alreadyButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            alreadyButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -24)
        ])
    }
    
    @objc private func backToLogin() {
        navigationController?.popViewController(animated: true)
    }
}

