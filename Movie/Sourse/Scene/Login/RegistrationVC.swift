import UIKit

final class RegistrationViewController: UIViewController {
    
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
        l.textColor = .assetOrange
        l.font = .boldSystemFont(ofSize: 24)
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()
    
    private lazy var loginTF = makeTextField("Логин")
    private lazy var emailTF = makeTextField("Email")
    private lazy var nameTF = makeTextField("Имя")
    private lazy var passwordTF = makeTextField("Пароль", isSecure: true)
    private lazy var confirmTF = makeTextField("Подтвердите пароль", isSecure: true)
    private lazy var birthdayTF = makeTextField("Дата рождения", rightImageSystemName: "calendar")
    
    
    private lazy var datePicker: UIDatePicker = {
        let pick = UIDatePicker()
        pick.datePickerMode = .date
        pick.preferredDatePickerStyle = .wheels
        pick.locale = Locale(identifier: "ru_RU")
        pick.maximumDate = Calendar.current.date(byAdding: .year, value: -13, to: Date())
        pick.addTarget(self, action: #selector(dateChange), for: .valueChanged)
        
        return pick
    }()
    
    private lazy var genderControl: UISegmentedControl = {
        let sc = UISegmentedControl(items: ["Мужчина", "Женщина"])
        sc.selectedSegmentIndex = 0
        sc.selectedSegmentTintColor = .assetOrange
        sc.backgroundColor = .clear
        sc.setTitleTextAttributes([.foregroundColor: UIColor.lightGray, .font: UIFont.systemFont(ofSize: 16)], for: .normal)
        sc.setTitleTextAttributes([.foregroundColor: UIColor.black, .font: UIFont.systemFont(ofSize: 16)], for: .selected)
        
        sc.layer.borderWidth = 1
        sc.layer.borderColor = UIColor.white.cgColor
        sc.layer.cornerRadius = 8
        sc.translatesAutoresizingMaskIntoConstraints = false
        return sc
    }()
    
    private lazy var registerButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Зарегистрироваться", for: .normal)
        b.setTitleColor(.assetOrange, for: .normal)
        b.titleLabel?.font = .boldSystemFont(ofSize: 18)
        b.backgroundColor = .clear
        b.layer.borderWidth = 1
        b.layer.borderColor = UIColor.white.cgColor
        b.layer.cornerRadius = 4
        b.translatesAutoresizingMaskIntoConstraints = false
        
        b.addTarget(self, action: #selector(registerTap), for: .touchUpInside)
        b.isEnabled = false
        b.alpha = 0.5
        return b
    }()
    
    private lazy var alreadyButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("У меня уже есть аккаунт", for: .normal)
        b.setTitleColor(.assetOrange, for: .normal)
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
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            logoImageView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 24),
            logoImageView.widthAnchor.constraint(equalToConstant: 147),
            logoImageView.heightAnchor.constraint(equalToConstant: 100),
            
            titleLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 24),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 19),
            
            stack.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -13),
            
            alreadyButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -2),
            alreadyButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            registerButton.bottomAnchor.constraint(equalTo: alreadyButton.topAnchor, constant: -16),
            registerButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            registerButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            
            loginTF.heightAnchor.constraint(equalToConstant: 44),
            emailTF.heightAnchor.constraint(equalToConstant: 44),
            nameTF.heightAnchor.constraint(equalToConstant: 44),
            passwordTF.heightAnchor.constraint(equalToConstant: 44),
            confirmTF.heightAnchor.constraint(equalToConstant: 44),
            birthdayTF.heightAnchor.constraint(equalToConstant: 44),
            genderControl.heightAnchor.constraint(equalToConstant: 36),
            registerButton.heightAnchor.constraint(equalToConstant: 44),
            alreadyButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    @objc private func backToLogin() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func dateChange() {
        
    }
    
    @objc private func registerTap(){
        
    }
}

