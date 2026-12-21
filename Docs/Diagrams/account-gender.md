# Выбор пола при регистрации и в профиле

## До рефакторинга

```mermaid
classDiagram
    class RegistrationRequest {
        Int gender
    }
    class InfoAcc {
        Int gender
    }
    RegistrationViewController ..> RegistrationRequest : индекс кнопки
    AuthService ..> RegistrationRequest : отправляет индекс
    ProfileViewController ..> InfoAcc : код сразу задаёт индекс
```

## После рефакторинга

```mermaid
classDiagram
    class RegistrationRequest {
        AccountGender gender
    }
    class AccountGender {
        <<enumeration>>
        male = 0
        female = 1
        String title
    }
    class InfoAcc {
        Int gender
    }
    RegistrationViewController ..> AccountGender : allCases по индексу
    RegistrationViewController ..> RegistrationRequest : заполняет анкету
    RegistrationRequest --> AccountGender : gender
    AuthService ..> RegistrationRequest : отправляет gender.rawValue
    ProfileViewController ..> InfoAcc : получает код
    ProfileViewController ..> AccountGender : rawValue и поиск индекса в allCases
```
