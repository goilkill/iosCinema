# Адрес API

## До рефакторинга

```mermaid
classDiagram
    class AuthService {
        -baseURL
    }
    class ProfileService {
        -infoURL
        -logoutURL
    }
    class MovieService {
        -url
    }
    note for AuthService "https://react-midterm.kreosoft.space/api/account"
    note for ProfileService "https://react-midterm.kreosoft.space/api/account/profile<br/>https://react-midterm.kreosoft.space/api/account/logout"
    note for MovieService "https://react-midterm.kreosoft.space/api"
```

## После рефакторинга

```mermaid
classDiagram
    class APIConfiguration {
        String baseURL$
    }
    note for APIConfiguration "https://react-midterm.kreosoft.space/api"
    AuthService ..> APIConfiguration : /account
    ProfileService ..> APIConfiguration : /account/profile
    ProfileService ..> APIConfiguration : /account/logout
    MovieService ..> APIConfiguration : /movies
```
