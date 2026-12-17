# Диаграммы классов регистрации

[Issue #1 «Группы данных»](https://github.com/goilkill/iosCinema/issues/1)

## До рефакторинга

```mermaid
classDiagram
    class RegistrationViewController {
        -registerTap()
    }
    class AuthService {
        registration(username, name, password, email, birthDate, gender, completion)
    }
    RegistrationViewController ..> AuthService : передаёт шесть полей
```

## После рефакторинга

```mermaid
classDiagram
    class RegistrationViewController {
        -registerTap()
    }
    class AuthService {
        registration(request, completion)
    }
    class RegistrationRequest {
        <<struct>>
        String username
        String name
        String password
        String email
        Date birthDate
        Int gender
    }
    RegistrationViewController ..> AuthService : передаёт анкету
    RegistrationViewController ..> RegistrationRequest : создаёт
    AuthService ..> RegistrationRequest : принимает
```
