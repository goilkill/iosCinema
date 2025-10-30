import UIKit
import Alamofire

final class LoginViewController: UIViewController {
    
    private lazy var logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = .logo
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private lazy var loginTextField = createCommonShape.makeTextField("Логин")
    private lazy var loginError = createCommonShape.makeError()
    private lazy var passwordTextField = createCommonShape.makeTextField("Пароль")
    private lazy var passwordError = createCommonShape.makeError()
    
    private lazy var stack: UIStackView = {
        let s = UIStackView(arrangedSubviews:[
            loginTextField, loginError,
            passwordTextField, passwordError
        ])
        s.axis = .vertical
        s.spacing = 16
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()
    
    private lazy var loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Войти", for: .normal)
        button.setTitleColor(.assetOrange, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        
        button.layer.borderColor = UIColor.white.cgColor
        button.layer.borderWidth = 1
        button.layer.cornerRadius = 4
        
        button.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.isEnabled = false
        button.alpha = 0.5
        return button
    }()
    
    private lazy var registrationButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Регистрация", for: .normal)
        button.setTitleColor(.assetOrange, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        
        button.addTarget(self, action: #selector(registrationButtonTapped), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    
    init(){
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder){
        fatalError("init hasn`t been initialied logVC")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setup()
        
        loginTextField.addTarget(self, action: #selector(loginChange), for: .editingChanged)
        passwordTextField.addTarget(self, action: #selector(passwordChange), for: .editingChanged)
    }

    private func setup() {
        view.addSubview(logoImageView)
        view.addSubview(stack)
        view.addSubview(loginButton)
        view.addSubview(registrationButton)
        
            
        NSLayoutConstraint.activate([
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
            logoImageView.widthAnchor.constraint(equalToConstant: 250),
            logoImageView.heightAnchor.constraint(equalToConstant: 170),
            
            stack.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 97),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            loginTextField.heightAnchor.constraint(equalToConstant: 44),
            passwordTextField.heightAnchor.constraint(equalToConstant: 44),
            
            registrationButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -2),
            registrationButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            registrationButton.heightAnchor.constraint(equalToConstant: 32),
            registrationButton.widthAnchor.constraint(equalToConstant: 343),
            
            loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            loginButton.bottomAnchor.constraint(equalTo: registrationButton.topAnchor, constant: -16),
            loginButton.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        loginTextField.delegate = self
        passwordTextField.delegate = self
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(closeKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    private func validateAllFileds(){
        let isLoginValid = ValidationService.validLogin(loginTextField, loginError)
        let isPasswordValid = ValidationService.validPassword(passwordTextField, passwordError)
        
        let allValid = isLoginValid && isPasswordValid
        
        loginButton.isEnabled = allValid
        loginButton.alpha = allValid ? 1.0 : 0.5
    }
    
    @objc private func loginButtonTapped() {
        print("Вход: логин = \(loginTextField.text!), пароль = \(passwordTextField.text!)")
        
        //тут alamofire апишка подключить
        
        
        navigationController?.pushViewController(MainScreenViewController(), animated: true)
    }
    
    @objc private func loginChange(){_ = ValidationService.validLogin(loginTextField, loginError)}
    @objc private func passwordChange(){validateAllFileds()}
    
    @objc private func closeKeyboard(){view.endEditing(true)}
    
    @objc private func registrationButtonTapped() {
        navigationController?.pushViewController(RegistrationViewController(), animated: true)
    }
    
}
