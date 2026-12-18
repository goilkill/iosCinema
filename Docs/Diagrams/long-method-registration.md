# Диаграммы классов отправки формы регистрации

На диаграммах показаны только методы, связанные с нажатием кнопки регистрации.

## До рефакторинга

В `registerTap()` я собирал анкету, переключал индикатор, отправлял запрос и показывал результат.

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

`registerTap()` собирает анкету, включает крутилку загрузки и отправляет запрос. `submitRegistration()` передаёт ответ в `handleRegistrationResult()`. Там решается, показать окно об успехе или сообщение об ошибке.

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

Раньше все шаги были внутри `registerTap()`. Теперь из него видно порядок вызовов, а за ответ отвечает отдельный метод.

```mermaid
flowchart LR
    tap["registerTap()"] --> form["makeRegistrationRequest()<br/>Собрать анкету"]
    form --> loading["setRegistrationInProgress(true)<br/>Включить загрузку"]
    loading --> submit["submitRegistration()<br/>Отправить запрос"]
    submit -->|ответ| result["handleRegistrationResult()<br/>Показать успех или ошибку"]
```
