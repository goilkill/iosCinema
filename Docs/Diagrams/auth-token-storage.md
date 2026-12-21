# Диаграммы классов хранения токена

## До рефакторинга

```mermaid
classDiagram
    SceneDelegate ..> KeychainSwift : читает
    AuthService ..> KeychainSwift : сохраняет
    MovieService ..> KeychainSwift : читает
    ProfileService ..> KeychainSwift : читает и удаляет
```

## После рефакторинга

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
