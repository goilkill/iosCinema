# Диаграммы классов хранения токена

На диаграммах показано, откуда приложение читает токен, куда его сохраняет и где удаляет при выходе.

## До рефакторинга

Четыре класса обращаются к Keychain напрямую. Каждый сам указывает ключ `AuthToken`.

```mermaid
classDiagram
    SceneDelegate ..> KeychainSwift : читает
    AuthService ..> KeychainSwift : сохраняет
    MovieService ..> KeychainSwift : читает
    ProfileService ..> KeychainSwift : читает и удаляет
```

## После рефакторинга

Четыре класса вызывают методы `AuthTokenStore`. Ключ и обращения к Keychain теперь в одном файле.

```mermaid
classDiagram
    class AuthTokenStore {
        <<struct>>
        read()
        save(token)
        delete()
    }
    SceneDelegate ..> AuthTokenStore : читает
    AuthService ..> AuthTokenStore : сохраняет
    MovieService ..> AuthTokenStore : читает
    ProfileService ..> AuthTokenStore : читает и удаляет
    AuthTokenStore ..> KeychainSwift : хранит токен
```
