import UIKit

final class LoginViewController: UIViewController {
    private let accentColor = UIColor(red: 253/255, green: 112/255, blue: 61/255, alpha: 1)
    
    private lazy var logoImageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.image = .logo
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private lazy var loginTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Логин"
        textField.textColor = accentColor
        textField.font = UIFont.systemFont(ofSize: 16)
        textField.borderStyle = .none
        textField.backgroundColor = .clear
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.white.cgColor
        textField.layer.cornerRadius = 8
        
    
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
        textField.leftViewMode = .always
        textField.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
        textField.rightViewMode = .always
        
        
        textField.attributedPlaceholder = NSAttributedString(
            string: "Логин",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray]
        )
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        
        
        return textField
    }()
    
    
    private lazy var passwordTextField: UITextField = {
            let textField = UITextField()
            textField.placeholder = "Пароль"
            textField.textColor = accentColor
            textField.font = UIFont.systemFont(ofSize: 16)
            textField.borderStyle = .none
            textField.backgroundColor = .clear
            textField.isSecureTextEntry = true
            textField.autocapitalizationType = .none
            textField.autocorrectionType = .no
            
            
            textField.layer.borderWidth = 1
            textField.layer.borderColor = UIColor.white.cgColor
            textField.layer.cornerRadius = 8
            
            
            textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
            textField.leftViewMode = .always
            textField.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
            textField.rightViewMode = .always
            
            textField.attributedPlaceholder = NSAttributedString(
                string: "Пароль",
                attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray]
            )
            
            textField.translatesAutoresizingMaskIntoConstraints = false
            return textField
        }()

    
    private lazy var loginButton: UIButton = {
            let button = UIButton(type: .system)
            button.setTitle("Войти", for: .normal)
            button.setTitleColor(accentColor, for: .normal)
            button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
            button.backgroundColor = .clear

            button.layer.borderWidth = 1
            button.layer.borderColor = UIColor.white.cgColor
            button.layer.cornerRadius = 8
            
            button.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
            
            button.translatesAutoresizingMaskIntoConstraints = false
            return button
        }()
        
        
        private lazy var registrationButton: UIButton = {
            let button = UIButton(type: .system)
            button.setTitle("Регистрация", for: .normal)
            button.setTitleColor(accentColor, for: .normal)
            button.titleLabel?.font = UIFont.systemFont(ofSize: 16)
            button.backgroundColor = .clear
            
            button.addTarget(self, action: #selector(registrationButtonTapped), for: .touchUpInside)
            
            button.translatesAutoresizingMaskIntoConstraints = false
            return button
        }()
    
    
    init(){
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder){
        fatalError("init hasn`t been initialied")
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }
    
    func setup(){
        view.backgroundColor = .black
        setupLogo()
        setupTextFields()
        setupLoginButton()
        setupRegistrationButton()
        
    }
    
    private func setupLogo() {
            view.addSubview(logoImageView)
            NSLayoutConstraint.activate([
                logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
                logoImageView.widthAnchor.constraint(equalToConstant: 200),
                logoImageView.heightAnchor.constraint(equalToConstant: 135)
            ])
        }
        
        
    private func setupTextFields() {
        view.addSubview(loginTextField)
        view.addSubview(passwordTextField)
        
        NSLayoutConstraint.activate([
            loginTextField.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 24),
            loginTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            loginTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            loginTextField.heightAnchor.constraint(equalToConstant: 50),
            
            passwordTextField.topAnchor.constraint(equalTo: loginTextField.bottomAnchor, constant: 16),
            passwordTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            passwordTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            passwordTextField.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    private func setupLoginButton() {
            view.addSubview(loginButton)
            
            NSLayoutConstraint.activate([
                loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
                loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
                loginButton.heightAnchor.constraint(equalToConstant: 50)
            ])
        }
        
       
    private func setupRegistrationButton() {
        view.addSubview(registrationButton)
        
        NSLayoutConstraint.activate([
            registrationButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24),
            registrationButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginButton.bottomAnchor.constraint(equalTo: registrationButton.topAnchor, constant: -16)
        ])
    }
    
    
    
    
    
    
    @objc private func loginButtonTapped() {
        guard let login = loginTextField.text, !login.isEmpty,
              let password = passwordTextField.text, !password.isEmpty else {
            showAlert(message: "Пожалуйста, заполните все поля")
            return
        }
        print("Вход: логин = \(login), пароль = \(password)")
        
    }
        
        @objc private func registrationButtonTapped() {
            let vc = RegistrationViewController()
            navigationController?.pushViewController(vc, animated: true)
        }
    
    private func showAlert(message: String) {
            let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    
}
