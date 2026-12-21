import UIKit

final class ProfileViewController: UIViewController {

    private var infoAccount: InfoAcc?

    private lazy var icon: UIImageView = {
        let img = UIImageView()
        img.image = .profileLogo
        img.contentMode = .scaleAspectFit
        img.translatesAutoresizingMaskIntoConstraints = false
        img.layer.cornerRadius = 44
        img.clipsToBounds = true
        return img
    }()

    private lazy var nameProfile: UILabel = {
        let nameP = UILabel()
        nameP.text = "Тест"
        nameP.textColor = .white
        nameP.font = .boldSystemFont(ofSize: 24)
        nameP.translatesAutoresizingMaskIntoConstraints = false
        return nameP
    }()

    private lazy var emailLabel = CreateCommonShape.makeLabel("E-mail")
    private lazy var emailTF = CreateCommonShape.makeTextField("Email", isEnable: false)

    private lazy var nameLabel = CreateCommonShape.makeLabel("Имя")
    private lazy var nameTF = CreateCommonShape.makeTextField("Имя", isEnable: false)

    private lazy var birthdayLabel = CreateCommonShape.makeLabel("Дата рождения")
    private lazy var birthdayTF = CreateCommonShape.makeTextField("Дата рождения", isEnable: false)

    private lazy var genderLabel = CreateCommonShape.makeLabel("Пол")
    private lazy var genderControl: UISegmentedControl = {
        let segCon = UISegmentedControl(items: AccountGender.allCases.map(\.title))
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
        segCon.isEnabled = false
        segCon.translatesAutoresizingMaskIntoConstraints = false
        return segCon
    }()

    private lazy var stack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            emailLabel, emailTF,
            nameLabel, nameTF,
            birthdayLabel, birthdayTF,
            genderLabel, genderControl
        ])
        stack.axis = .vertical
        stack.spacing = 8

        stack.setCustomSpacing(12, after: emailTF)
        stack.setCustomSpacing(12, after: nameTF)
        stack.setCustomSpacing(12, after: birthdayTF)
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    private lazy var logoutButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Выйти из аккаунта", for: .normal)
        btn.setTitleColor(.assetOrange, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 16)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(logoutTap), for: .touchUpInside)
        return btn
    }()

    init() {
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init hasn`t been initialied profileVC")
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadData()
    }

    private func loadData() {
        Task {
            await ProfileService.share.infoAccount { [weak self] result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let data):
                        self?.infoAccount = data
                        self?.fillProfile()
                    case .failure(let error):
                        self?.showAlert(message: "Ошибка загрузки профиля: \(error)")
                        self?.logoutTap()
                    }
                }
            }
        }

    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setup()
    }

    private func setup() {
        view.addSubview(icon)
        view.addSubview(nameProfile)
        view.addSubview(stack)
        view.addSubview(logoutButton)

        setupConstraints()
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            icon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            icon.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            icon.widthAnchor.constraint(equalToConstant: 88),
            icon.heightAnchor.constraint(equalToConstant: 88),

            nameProfile.centerYAnchor.constraint(equalTo: icon.centerYAnchor),
            nameProfile.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 16),
            nameProfile.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            stack.topAnchor.constraint(equalTo: icon.bottomAnchor, constant: 32),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            logoutButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoutButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -100),

            emailTF.heightAnchor.constraint(equalToConstant: 44),
            nameTF.heightAnchor.constraint(equalToConstant: 44),
            birthdayTF.heightAnchor.constraint(equalToConstant: 44),
            genderControl.heightAnchor.constraint(equalToConstant: 44)

        ])
    }

    private func showAlert(title: String = "Ошибка", message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)

    }

    @objc private func logoutTap() {
        ProfileService.share.logout { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(_):
                    break
                case .failure(let error):
                    self?.showAlert(message: "Ошибка выхода из профиля: \(error)")
                }
            }
        }
        guard let window = view.window else {
            return
        }

        let nav = UINavigationController(rootViewController: LoginViewController())
        nav.setNavigationBarHidden(true, animated: false)

        window.rootViewController = nav
        window.makeKeyAndVisible()
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil)
    }

    private func fillProfile() {
        nameProfile.text = infoAccount?.nickName
        nameTF.text = infoAccount?.name
        emailTF.text = infoAccount?.email
        let gender = AccountGender(rawValue: infoAccount?.gender ?? AccountGender.male.rawValue)
        genderControl.selectedSegmentIndex = gender.flatMap { AccountGender.allCases.firstIndex(of: $0) }
            ?? UISegmentedControl.noSegment
        birthdayTF.text = formatBirthDate(infoAccount?.birthDate ?? "")
    }

    private func formatBirthDate(_ dateString: String) -> String? {
        let datePart = String(dateString.prefix(10))
        let comps = datePart.split(separator: "-")
        guard comps.count == 3 else { return dateString }
        return "\(comps[2]).\(comps[1]).\(comps[0])"
    }
}
