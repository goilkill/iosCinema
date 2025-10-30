import UIKit
import Alamofire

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
    
    private lazy var loginTF = createCommonShape.makeTextField("Логин")
    private lazy var emailTF = createCommonShape.makeTextField("Email")
    private lazy var nameTF = createCommonShape.makeTextField("Имя")
    private lazy var passwordTF = createCommonShape.makeTextField("Пароль", isSecure: true)
    private lazy var confirmTF = createCommonShape.makeTextField("Подтвердите пароль", isSecure: true)
    private lazy var birthdayTF = createCommonShape.makeTextField("Дата рождения", rightImageSystemName: "calendar")
    
    private lazy var loginError = createCommonShape.makeError()
    private lazy var emailError = createCommonShape.makeError()
    private lazy var nameError = createCommonShape.makeError()
    private lazy var passwordError = createCommonShape.makeError()
    private lazy var confirmError = createCommonShape.makeError()
    private lazy var birthdayError = createCommonShape.makeError()

    private lazy var datePicker: UIDatePicker = {
        let pick = UIDatePicker()
        pick.datePickerMode = .date
        pick.preferredDatePickerStyle = .inline
        pick.overrideUserInterfaceStyle = .dark
        pick.tintColor = .assetOrange
        pick.locale = Locale(identifier: "ru_RU")
        pick.maximumDate = Calendar.current.date(byAdding: .year, value: -12, to: Date())
        pick.addTarget(self, action: #selector(dateChange), for: .valueChanged)
        return pick
    }()
    
    private lazy var datePickerToolBar: UIToolbar = {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Готово", style: .done, target: self, action: #selector(datePickerDone))
        doneButton.tintColor = .assetOrange
        let space = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        toolbar.setItems([space,doneButton], animated: false)
        return toolbar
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
        sc.layer.cornerRadius = 4
        sc.translatesAutoresizingMaskIntoConstraints = false
        return sc
    }()
    
    private lazy var registerButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Зарегистрироваться", for: .normal)
        b.setTitleColor(.assetOrange, for: .normal)
        b.titleLabel?.font = .boldSystemFont(ofSize: 16)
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
        let s = UIStackView(arrangedSubviews:[
            loginTF, loginError,
            emailTF, emailError,
            nameTF, nameError,
            passwordTF, passwordError,
            confirmTF, confirmError,
            birthdayTF, birthdayError,
            genderControl])
        s.axis = .vertical
        s.spacing = 16
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()
    
    init(){
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied regVC")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setup()
        setupDatePicker()
        setupKeyboard()
        
        loginTF.addTarget(self, action: #selector(loginChange), for: .editingChanged)
        emailTF.addTarget(self, action: #selector(emailChange), for: .editingChanged)
        nameTF.addTarget(self, action: #selector(nameChange), for: .editingChanged)
        passwordTF.addTarget(self, action: #selector(passwordChange), for: .editingChanged)
        confirmTF.addTarget(self, action: #selector(confirmChange), for: .editingChanged)
        birthdayTF.addTarget(self, action: #selector(birthdayChange), for: .editingChanged)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        NotificationCenter.default.removeObserver(self)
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
            logoImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 24),
            logoImageView.widthAnchor.constraint(equalToConstant: 147),
            logoImageView.heightAnchor.constraint(equalToConstant: 100),
            
            titleLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 24),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 19),
            
            stack.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            registerButton.topAnchor.constraint(equalTo: stack.bottomAnchor, constant: 94),
            registerButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            registerButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            registerButton.heightAnchor.constraint(equalToConstant: 44),
            
            alreadyButton.topAnchor.constraint(equalTo: registerButton.bottomAnchor, constant: 16),
            alreadyButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            alreadyButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            alreadyButton.heightAnchor.constraint(equalToConstant: 32),
            alreadyButton.widthAnchor.constraint(equalToConstant: 343),
            
            loginTF.heightAnchor.constraint(equalToConstant: 44),
            emailTF.heightAnchor.constraint(equalToConstant: 44),
            nameTF.heightAnchor.constraint(equalToConstant: 44),
            passwordTF.heightAnchor.constraint(equalToConstant: 44),
            confirmTF.heightAnchor.constraint(equalToConstant: 44),
            birthdayTF.heightAnchor.constraint(equalToConstant: 44),
            genderControl.heightAnchor.constraint(equalToConstant: 36)
        ])
        
        [loginTF,emailTF,nameTF,passwordTF,confirmTF,birthdayTF].forEach{
            $0.delegate = self
        }
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(closeKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    private func setupDatePicker(){
        birthdayTF.inputView = datePicker
        birthdayTF.inputAccessoryView = datePickerToolBar
    }
    
    private func setupKeyboard(){
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }
    
    @objc private func keyboardWillShow(notif: NSNotification){
        guard let keyboardFrame = notif.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else {
            return
        }
        let content = UIEdgeInsets(top: 0, left: 0, bottom: keyboardFrame.height, right: 0)
        scrollView.contentInset = content
        scrollView.scrollIndicatorInsets = content
    }
    @objc private func keyboardWillHide(notif: NSNotification){
        scrollView.contentInset = .zero
        scrollView.scrollIndicatorInsets = .zero
    }
    
    @objc private func loginChange(){_ = ValidationService.validLogin(loginTF, loginError)}
    @objc private func emailChange(){_ = ValidationService.validEmail(emailTF, emailError)}
    @objc private func nameChange(){_ = ValidationService.validName(nameTF, nameError)}
    @objc private func passwordChange(){_ = ValidationService.validPassword(passwordTF, passwordError)}
    @objc private func confirmChange(){_ = ValidationService.passwordMatch(passwordTF, confirmTF, confirmError)}
    @objc private func birthdayChange(){_ = ValidationService.validBirthday(birthdayTF, birthdayError, checkDate)}
    
    private func validateAllFileds(){
        let isLoginValid = ValidationService.validLogin(loginTF, loginError)
        let isEmailValid = ValidationService.validEmail(emailTF, emailError)
        let isNameValid = ValidationService.validName(nameTF, nameError)
        let isPasswordValid = ValidationService.validPassword(passwordTF, passwordError)
        let isConfirmValid = ValidationService.passwordMatch(passwordTF, confirmTF, confirmError)
        let isBirthdayValid = ValidationService.validBirthday(birthdayTF, birthdayError, checkDate)
        
        let allValid = isLoginValid && isEmailValid && isNameValid && isPasswordValid && isConfirmValid && isBirthdayValid
        
        registerButton.isEnabled = allValid
        registerButton.alpha = allValid ? 1.0 : 0.5
    }
    
    
    @objc private func closeKeyboard(){view.endEditing(true)}
    
    @objc private func backToLogin(){navigationController?.popViewController(animated: true)}
    
    @objc private func datePickerDone(){birthdayTF.resignFirstResponder()}
    
    var checkDate: Date?
    
    @objc private func dateChange() {
        checkDate = datePicker.date
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.locale = Locale(identifier: "ru_RU")
        birthdayTF.text = formatter.string(from: datePicker.date)
        validateAllFileds()
    }
    
    @objc private func registerTap() {
        print("Регистрация:")
        print("Логин: \(loginTF.text ?? "")")
        print("Email: \(emailTF.text ?? "")")
        print("Имя: \(nameTF.text ?? "")")
        print("Пол: \(genderControl.selectedSegmentIndex == 0 ? "Мужчина" : "Женщина")")
        print("Дата: \(birthdayTF.text ?? "")")
        
        //Alamofire тут апишку подключить
    }
}

