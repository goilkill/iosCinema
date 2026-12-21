# Отправка формы регистрации

## До рефакторинга

```mermaid
classDiagram
    class RegistrationViewController {
        -registerTap()
    }
    RegistrationViewController ..> RegistrationRequest : собирает анкету
    RegistrationViewController ..> AuthService : отправляет запрос
    RegistrationViewController ..> UIAlertController : показывает результат
```

```mermaid
flowchart TB
    subgraph old["registerTap()"]
        form["Сбор полей"] --> loading["Блокировка кнопки и запуск индикатора"]
        loading --> send["Отправка анкеты"]
        send --> restore["Остановка индикатора и разблокировка кнопки"]
        restore --> result{"Результат"}
        result -->|Успех| alert["Создание окна с кнопкой OK"]
        result -->|Ошибка| fail["Показ ошибки"]
    end
```

## После рефакторинга

```mermaid
classDiagram
    class RegistrationViewController {
        -registerTap()
        -makeRegistrationRequest() RegistrationRequest
        -setRegistrationInProgress(isInProgress)
        -submitRegistration(request)
        -handleRegistrationResult(result)
        -showRegistrationSuccess()
    }
    RegistrationViewController ..> RegistrationRequest : makeRegistrationRequest
    RegistrationViewController ..> AuthService : submitRegistration
    RegistrationViewController ..> UIAlertController : showRegistrationSuccess
```

```mermaid
flowchart TB
    tap["registerTap()"] --> form{"makeRegistrationRequest()"}
    form -->|Нет данных| fail["showAlert()"]
    form -->|Анкета| loading["setRegistrationInProgress(true)"]
    loading --> send["submitRegistration()"]
    send -->|Ответ| handle["handleRegistrationResult()"]
    handle --> stop["setRegistrationInProgress(false)"]
    stop -->|Успех| success["showRegistrationSuccess()"]
    stop -->|Ошибка| fail
```
