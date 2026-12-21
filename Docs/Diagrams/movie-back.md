# Возврат с экрана фильма

## До рефакторинга

```mermaid
classDiagram
    class MovieDetailView {
        -getTopViewController() UIViewController
    }
    MovieDetailView ..> UIApplication : connectedScenes
    MovieDetailView ..> UIWindowScene : windows
    MovieDetailView ..> UIViewController : presentedViewController
    MovieDetailView ..> UITabBarController : selectedViewController
    MovieDetailView ..> UINavigationController : topViewController и popViewController
```

```mermaid
flowchart TB
    button["Назад"] --> win{"Сцена и окно найдены?"}
    win -->|Да| modal{"Есть открытый поверх экран?"}
    modal -->|Да| next["presentedViewController"] --> modal
    modal -->|Нет| nav{"UINavigationController?"}
    nav -->|Нет| tabs{"Выбрана вкладка?"}
    tabs -->|Да| nested{"Внутри UINavigationController?"}
    nav -->|Да| top["topViewController"]
    nested -->|Да| top
    nested -->|Нет| selected["selectedViewController"]
    tabs -->|Нет| found{"Есть navigationController?"}
    selected --> found
    top --> found
    found -->|Да| pop["popViewController"]
    found -->|Нет| stop["Выход"]
    win -->|Нет| stop
```

## После рефакторинга

```mermaid
classDiagram
    class MovieDetailView {
        -DismissAction dismiss
    }
    MovieDetailView ..> DismissAction : dismiss()
```
