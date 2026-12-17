# Диаграммы классов проверки длины полей

На диаграммах показаны только методы, относящиеся к проверке минимальной длины.

## До рефакторинга

Каждый из трёх методов отдельно читает текст, проверяет длину и обновляет состояние ошибки.

```mermaid
classDiagram
    class LoginViewController
    class RegistrationViewController
    class ValidationService {
        validLogin(field, label) Bool$
        validPassword(field, label) Bool$
        validName(field, label) Bool$
    }
    LoginViewController ..> ValidationService : проверяет логин и пароль
    RegistrationViewController ..> ValidationService : проверяет логин, пароль и имя
```

## После рефакторинга

Каждый из трёх методов вызывает `validateMinimumLength` со своим порогом и сообщением. Общий метод проверяет текст и обновляет состояние ошибки.

```mermaid
classDiagram
    class LoginViewController
    class RegistrationViewController
    class ValidationService {
        validLogin(field, label) Bool$
        validPassword(field, label) Bool$
        validName(field, label) Bool$
        -validateMinimumLength(field, label, minimumLength, message) Bool$
    }
    LoginViewController ..> ValidationService : проверяет логин и пароль
    RegistrationViewController ..> ValidationService : проверяет логин, пароль и имя
```
