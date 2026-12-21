# Диаграммы расчёта средней оценки

## До рефакторинга

```mermaid
classDiagram
    class GalleryMovieCell {
        configure(with movie)
        -calculateAverageRating(from reviews) Double
    }
    class MovieElementModel {
        RewiewsModel[] reviews
    }
    GalleryMovieCell ..> MovieElementModel : берёт отзывы
```

## После рефакторинга

```mermaid
classDiagram
    class GalleryMovieCell {
        configure(with movie)
    }
    class MovieElementModel {
        RewiewsModel[] reviews
        Double averageRating
    }
    GalleryMovieCell ..> MovieElementModel : читает averageRating
```

```mermaid
flowchart LR
    cell["GalleryMovieCell.configure"] --> value["movie.averageRating"]
    subgraph movie["MovieElementModel"]
        value --> list["self.reviews"]
        list -->|Пусто| zero["0.0"]
        list -->|Есть отзывы| mean["Сумма rating / reviews.count"]
    end
```
