# Загрузка страницы фильмов

## До рефакторинга

```mermaid
classDiagram
    class MovieService {
        -_getMovies(page, isFirstPage)
        -handleSuccesReq(result: MoviePageList, isFirstPage: Bool)
    }
    MovieService ..> JSONDecoder : декодирует MoviePageList
```

```mermaid
flowchart TB
    subgraph original["_getMovies()"]
        send["Запрос страницы"] --> network{"Данные получены?"}
        network -->|Да| http{"Статус 2xx?"}
        http -->|Да| decode{"JSON разобран?"}
        network -->|Нет| fail["Ошибка"]
        http -->|Нет| fail
        decode -->|Нет| fail
    end
    decode -->|Да| apply["handleSuccesReq()"]
```

## После рефакторинга

```mermaid
classDiagram
    class MovieService {
        -loadPage(page)
        -handleMoviesResponse(result, requestedPage)
        -showFirstPage(movies)
        onDidLoadMovies
        onDidLoadNextPage
    }
    class DataRequest {
        validate(statusCode)
        responseDecodable(of)
    }
    MovieService ..> DataRequest : запрашивает MoviePageList
    MainScreenViewController ..> MovieService : получает страницы
```

```mermaid
flowchart TB
    request["loadPage()"] --> validate["Alamofire · validate + responseDecodable"]
    validate --> result{"handleMoviesResponse()"}
    result -->|Ошибка| error["Сообщение об ошибке"]
    result -->|Успех| first{"Первая страница?"}
    first -->|Да| start["showFirstPage()"]
    first -->|Нет| append["onDidLoadNextPage"]
    start --> reset["defer · isLoading = false"]
    append --> reset
    error --> reset
```
