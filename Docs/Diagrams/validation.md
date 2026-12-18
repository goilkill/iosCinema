# Диаграммы классов проверки длины полей

В `ValidationService` было три реализации проверки длины. После рефакторинга осталась одна реализация, которую вызывают три коротких метода.

## До рефакторинга

Каждый из трёх методов отдельно читает текст, проверяет длину и обновляет состояние ошибки.

```mermaid
classDiagram
    class ValidationService {
        validLogin(field, label) Bool$
        validPassword(field, label) Bool$
        validName(field, label) Bool$
    }
```

## После рефакторинга

В трёх коротких методах остались порог и сообщение для поля. Чтение текста, проверка длины и обновление ошибки теперь в одном методе `validateMinimumLength`.

```mermaid
classDiagram
    class ValidationService {
        validLogin(field, label) Bool$
        validPassword(field, label) Bool$
        validName(field, label) Bool$
        -validateMinimumLength(field, label, minimumLength, message) Bool$
    }
```

## Как изменилась проверка

```mermaid
flowchart TB
    subgraph before["До: три копии проверки"]
        direction TB
        oldLogin["validLogin()"] --> loginCheck["Проверка длины и показ ошибки"]
        oldPassword["validPassword()"] --> passwordCheck["Проверка длины и показ ошибки"]
        oldName["validName()"] --> nameCheck["Проверка длины и показ ошибки"]
    end
    subgraph after["После: одна общая проверка"]
        direction TB
        login["validLogin()"] -->|минимум 3| shared["validateMinimumLength()<br/>Проверка длины и показ ошибки"]
        password["validPassword()"] -->|минимум 6| shared
        name["validName()"] -->|минимум 2| shared
    end
```
