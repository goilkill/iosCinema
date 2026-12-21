# Обработка ответа при входе и регистрации

## До рефакторинга

```mermaid
classDiagram
    class AuthService {
        login(username, password, completion)
        registration(request, completion)
    }
    AuthService ..> JSONDecoder : login и registration
    AuthService ..> AuthTokenStore : login и registration
```

```mermaid
flowchart TB
    login["login()"] --> result{"Результат запроса"}
    register["registration()"] --> result
    result -->|Успех| http{"Есть HTTP-ответ?"}
    http -->|Да| status{"Статус"}
    status -->|2xx| decode{"Успешный разбор JSON?"}
    decode -->|Да| token["Сохранить токен и вернуть успех"]
    result -->|Ошибка сети| failure["completion с ошибкой"]
    http -->|Нет| failure
    status -->|4xx| failure
    status -->|Остальные| failure
    decode -->|Нет| failure
```

## После рефакторинга

```mermaid
classDiagram
    class AuthService {
        login(username, password, completion)
        registration(request, completion)
        -sendAuthRequest(path, parameters, completion)
        -decodeAndSaveToken(from response) String
    }
    AuthService ..> JSONDecoder : decodeAndSaveToken
    AuthService ..> AuthTokenStore : decodeAndSaveToken
```

```mermaid
flowchart TB
    login["login()"] --> send["sendAuthRequest()"]
    register["registration()"] --> send
    send --> get["try response.result.get()"]
    get --> http["guard · есть HTTP-ответ"]
    http --> status["guard · статус 2xx"]
    status --> decode["try JSONDecoder.decode()"]
    decode --> save["Сохранить и вернуть токен"]
    get -.->|throw| error["Ошибка"]
    http -.->|throw| error
    status -.->|throw| error
    decode -.->|throw| error
    error --> finish["completion(result)"]
    save --> finish
```
