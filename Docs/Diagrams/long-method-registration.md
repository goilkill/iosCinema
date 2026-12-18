# Диаграммы классов отправки формы регистрации

## До рефакторинга

```mermaid
classDiagram
    class RegistrationViewController {
        -registerTap()
    }
    class AuthService {
        registration(request, completion)
    }
    RegistrationViewController ..> AuthService : отправляет анкету
```

## После рефакторинга

```mermaid
classDiagram
    class RegistrationViewController {
        -registerTap()
        -makeRegistrationRequest()
        -setRegistrationInProgress(isInProgress)
        -submitRegistration(request)
        -handleRegistrationResult(result, request)
        -showRegistrationSuccess()
    }
    class AuthService {
        registration(request, completion)
    }
    RegistrationViewController ..> AuthService : отправляет анкету
```

### Как разошлись действия по методам

```mermaid
flowchart LR
    tap["registerTap()"] --> form["makeRegistrationRequest()<br/>Собрать анкету"]
    form --> loading["setRegistrationInProgress(true)<br/>Включить загрузку"]
    loading --> submit["submitRegistration()<br/>Отправить запрос"]
    submit -->|ответ| result["handleRegistrationResult()<br/>Показать успех или ошибку"]
```
