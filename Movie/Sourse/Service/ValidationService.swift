import UIKit


final class ValidationService{
    
    @discardableResult
    static func validEmail(_ emailTF: UITextField,_ label: UILabel) -> Bool{
        guard let text = emailTF.text, !text.isEmpty else {
            showError(for: emailTF, label: label, message: "Email не может быть пустым")
            return false
        }
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        
        guard emailPredicate.evaluate(with: text) else {
            showError(for: emailTF, label: label, message: "Некорректный формат email")
            return false
        }
        hideError(for: emailTF, label: label)
        return true
    }
    
    @discardableResult
    static func validPassword(_ passwordTF: UITextField,_ label: UILabel) -> Bool{
        guard let text = passwordTF.text, !text.isEmpty, text.count >= 6 else {
            showError(for: passwordTF, label: label, message: "Минимум 6 символов")
            return false
        }
        hideError(for: passwordTF, label: label)
        return true
    }
    
    @discardableResult
    static func passwordMatch(_ passwordTF: UITextField,_ confirmTF: UITextField,_ label: UILabel) -> Bool{
        guard let text = confirmTF.text, !text.isEmpty, text == passwordTF.text else {
            showError(for: confirmTF, label: label, message: "Пароли не совпадают")
            return false
        }
        hideError(for: confirmTF, label: label)
        return true
    }
    
    @discardableResult
    static func validLogin(_ loginTF: UITextField,_ label: UILabel)-> Bool{
        guard let text = loginTF.text, !text.isEmpty, text.count >= 3 else {
            showError(for: loginTF, label: label, message: "Минимум 3 символа")
            return false
        }
        hideError(for: loginTF, label: label)
        return true
    }
    
    @discardableResult
    static func validName(_ nameTF: UITextField,_ label: UILabel)-> Bool{
        guard let text = nameTF.text, !text.isEmpty, text.count >= 2 else {
            showError(for: nameTF, label: label, message: "Минимум 2 символа")
            return false
        }
        hideError(for: nameTF, label: label)
        return true
    }
    
    @discardableResult
    static func validBirthday(_ birthdayTF: UITextField,_ label: UILabel,_ selectedDate: Date?) -> Bool{
        guard selectedDate != nil else {
            showError(for: birthdayTF, label: label, message: "Выберите дату рождения")
            return false
        }
        hideError(for: birthdayTF, label: label)
        return true
    }
}

private func showError(for textField: UITextField, label: UILabel, message: String) {
        textField.layer.borderColor = UIColor.red.cgColor
        label.text = message
        label.isHidden = false
    }
    
private func hideError(for textField: UITextField, label: UILabel) {
    textField.layer.borderColor = UIColor.white.cgColor
    label.isHidden = true
}

