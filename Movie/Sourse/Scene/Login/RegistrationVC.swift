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
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private lazy var logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = .logo
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private lazy var titleLabel: UILabel = {
        let lable = UILabel()
        lable.text = "Регистрация"
        lable.textColor = .assetOrange
        lable.font = .boldSystemFont(ofSize: 24)
        lable.translatesAutoresizingMaskIntoConstraints = false
        return lable
    }()

    private lazy var loginTF = CreateCommonShape.makeTextField("Логин")
    private lazy var emailTF = CreateCommonShape.makeTextField("Email")
    private lazy var nameTF = CreateCommonShape.makeTextField("Имя")
    private lazy var passwordTF = CreateCommonShape.makeTextField("Пароль", isSecure: true)
    private lazy var confirmTF = CreateCommonShape.makeTextField("Подтвердите пароль", isSecure: true)
    private lazy var birthdayTF = CreateCommonShape.makeTextField("Дата рождения", rightImageSystemName: "calendar")

    private lazy var loginError = CreateCommonShape.makeError()
    private lazy var emailError = CreateCommonShape.makeError()
    private lazy var nameError = CreateCommonShape.makeError()
    private lazy var passwordError = CreateCommonShape.makeError()
    private lazy var confirmError = CreateCommonShape.makeError()
    private lazy var birthdayError = CreateCommonShape.makeError()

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
        toolbar.setItems([space, doneButton], animated: false)
        return toolbar
    }()
    private lazy var activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView()
        indicator.color = .assetOrange
        indicator.style = .medium
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    private lazy var genderControl: UISegmentedControl = {
        let segCon = UISegmentedControl(items: ["Мужчина", "Женщина"])
        segCon.selectedSegmentIndex = 0
        segCon.selectedSegmentTintColor = .assetOrange
        segCon.backgroundColor = .clear
        segCon.setTitleTextAttributes([
            .foregroundColor: UIColor.lableProfile,
                .font: UIFont.systemFont(ofSize: 16)], for: .normal)
        segCon.setTitleTextAttributes([
            .foregroundColor: UIColor.white,
                .font: UIFont.systemFont(ofSize: 16)], for: .selected)

        segCon.layer.borderWidth = 1
        segCon.layer.borderColor = UIColor.white.cgColor
        segCon.layer.cornerRadius = 4
        segCon.translatesAutoresizingMaskIntoConstraints = false
        return segCon
    }()
    private lazy var registerButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Зарегистрироваться", for: .normal)
        btn.setTitleColor(.assetOrange, for: .normal)
        btn.titleLabel?.font = .boldSystemFont(ofSize: 16)
        btn.backgroundColor = .clear
        btn.layer.borderWidth = 1
        btn.layer.borderColor = UIColor.white.cgColor
        btn.layer.cornerRadius = 4
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(registerTap), for: .touchUpInside)
        btn.isEnabled = false
        btn.alpha = 0.5
        return btn
    }()
    private lazy var alreadyButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("У меня уже есть аккаунт", for: .normal)
        btn.setTitleColor(.assetOrange, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 16)
        btn.addTarget(self, action: #selector(backToLogin), for: .touchUpInside)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    private lazy var stack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            loginTF, loginError,
            emailTF, emailError,
            nameTF, nameError,
            passwordTF, passwordError,
            confirmTF, confirmError,
            birthdayTF, birthdayError,
            genderControl])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    var checkDate: Date?
    var animateLogoOnAppear = false

    init() {
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied regVC")
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if animateLogoOnAppear {
            logoImageView.transform = CGAffineTransform(scaleX: 1.6, y: 1.6)
            logoImageView.alpha = 0.0
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard animateLogoOnAppear else { return }
        UIView.animate(withDuration: 0.35,
                       delay: 0.0,
                       usingSpringWithDamping: 0.9,
                       initialSpringVelocity: 0.5,
                       options: [.curveEaseInOut]) {
            self.logoImageView.transform = .identity
            self.logoImageView.alpha = 1.0
        }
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
        addOnView()
        NSLayoutConstraint.activate( [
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

            registerButton.topAnchor.constraint(equalTo: stack.bottomAnchor, constant: 46),
            registerButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            registerButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            registerButton.heightAnchor.constraint(equalToConstant: 44),

            alreadyButton.topAnchor.constraint(equalTo: registerButton.bottomAnchor, constant: 8),
            alreadyButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            alreadyButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            alreadyButton.heightAnchor.constraint(equalToConstant: 32),
            alreadyButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -24),

            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            loginTF.heightAnchor.constraint(equalToConstant: 44),
            emailTF.heightAnchor.constraint(equalToConstant: 44),
            nameTF.heightAnchor.constraint(equalToConstant: 44),
            passwordTF.heightAnchor.constraint(equalToConstant: 44),
            confirmTF.heightAnchor.constraint(equalToConstant: 44),
            birthdayTF.heightAnchor.constraint(equalToConstant: 44),
            genderControl.heightAnchor.constraint(equalToConstant: 36)
        ])
        tapAndDekegate()
    }
    private func addOnView() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(logoImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(stack)
        contentView.addSubview(registerButton)
        contentView.addSubview(alreadyButton)
        view.addSubview(activityIndicator)
    }
}

extension RegistrationViewController {

    @objc func loginChange() {
        ValidationService.validLogin(loginTF, loginError)
    }

    @objc func emailChange() {
        ValidationService.validEmail(emailTF, emailError)
    }

    @objc func nameChange() {
        ValidationService.validName(nameTF, nameError)
    }

    @objc func passwordChange() {
        ValidationService.validPassword(passwordTF, passwordError)
    }

    @objc func confirmChange() {
        ValidationService.passwordMatch(passwordTF, confirmTF, confirmError)
    }

    @objc func birthdayChange() {
        ValidationService.validBirthday(birthdayTF, birthdayError, checkDate)
    }

    func validateAllFileds() {
        let isLoginValid = ValidationService.validLogin(loginTF, loginError)
        let isEmailValid = ValidationService.validEmail(emailTF, emailError)
        let isNameValid = ValidationService.validName(nameTF, nameError)
        let isPasswordValid = ValidationService.validPassword(passwordTF, passwordError)
        let isConfirmValid = ValidationService.passwordMatch(passwordTF, confirmTF, confirmError)
        let isBirthdayValid = ValidationService.validBirthday(birthdayTF, birthdayError, checkDate)

        let allValid = isLoginValid && isEmailValid
        && isNameValid && isPasswordValid
        && isConfirmValid && isBirthdayValid

        registerButton.isEnabled = allValid
        registerButton.alpha = allValid ? 1.0 : 0.5
    }
}

extension RegistrationViewController {
    private func tapAndDekegate() {
        [loginTF, emailTF, nameTF, passwordTF, confirmTF, birthdayTF].forEach {
            $0.delegate = self
        }

        let tap = UITapGestureRecognizer(target: self, action: #selector(closeKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    private func setupDatePicker() {
        birthdayTF.inputView = datePicker
        birthdayTF.inputAccessoryView = datePickerToolBar
    }

    @objc private func backToLogin() { navigationController?.popViewController(animated: true) }

    @objc private func datePickerDone() {birthdayTF.resignFirstResponder()}

    @objc private func dateChange() {
        checkDate = datePicker.date
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.locale = Locale(identifier: "ru_RU")
        birthdayTF.text = formatter.string(from: datePicker.date)
        validateAllFileds()
    }

    private func showAlert(title: String = "Ошибка", message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)

    }

    private func navigateToMainScreen() {
        guard let window = view.window else {
            return
        }

        let nav = UINavigationController(rootViewController: TabBarController())
        nav.setNavigationBarHidden(true, animated: false)

        window.rootViewController = nav
        window.makeKeyAndVisible()
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil)
    }
}

extension RegistrationViewController {
    @objc private func registerTap() {
        guard let request = makeRegistrationRequest() else {
            showAlert(message: "Заполните все поля!")
            return
        }

        setRegistrationInProgress(true)
        submitRegistration(request)
    }

    private func makeRegistrationRequest() -> RegistrationRequest? {
        guard let login = loginTF.text,
              let email = emailTF.text,
              let name = nameTF.text,
              let password = passwordTF.text,
              let birthDate = checkDate
        else {
            return nil
        }

        return RegistrationRequest(
            username: login,
            name: name,
            password: password,
            email: email,
            birthDate: birthDate,
            gender: genderControl.selectedSegmentIndex
        )
    }

    private func setRegistrationInProgress(_ isInProgress: Bool) {
        if isInProgress {
            activityIndicator.startAnimating()
        } else {
            activityIndicator.stopAnimating()
        }
        registerButton.isEnabled = !isInProgress
        registerButton.alpha = isInProgress ? 0.5 : 1.0
    }

    private func submitRegistration(_ request: RegistrationRequest) {
        AuthService.shared.registration(request) { [weak self] result in
            DispatchQueue.main.async {
                self?.handleRegistrationResult(result, request: request)
            }
        }
    }

    private func handleRegistrationResult(_ result: Result<String, Error>, request: RegistrationRequest) {
        setRegistrationInProgress(false)

        switch result {
        case .success(let data):
            print("Регистрация успешна! Токен: \(data)")
            print("Данные:")
            print("  Логин: \(request.name)")
            print("  Email: \(request.email)")
            print("  Имя: \(request.name)")
            print("  Пол: \(request.gender == 0 ? "Мужчина" : "Женщина")")
            print("  Дата рождения: \(request.birthDate)")
            showRegistrationSuccess()

        case .failure(let error):
            print("Ошибка входа - \(error)")
            showAlert(message: error.localizedDescription)
        }
    }

    private func showRegistrationSuccess() {
        let alert = UIAlertController(
            title: "Успех!",
            message: "Регистрация прошла успешно",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default) { [weak self] _ in
            self?.navigateToMainScreen()
        })
        present(alert, animated: true)
    }
}

extension RegistrationViewController {

    func setupKeyboard() {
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

    @objc func keyboardWillShow(notif: NSNotification) {
        guard let keyboardFrame = notif.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else {
            return
        }
        let content = UIEdgeInsets(top: 0, left: 0, bottom: keyboardFrame.height, right: 0)
        scrollView.contentInset = content
        scrollView.scrollIndicatorInsets = content
    }

    @objc func keyboardWillHide(notif: NSNotification) {
        scrollView.contentInset = .zero
        scrollView.scrollIndicatorInsets = .zero
    }

    @objc func closeKeyboard() {
        view.endEditing(true)
    }
}
