# Диаграммы работы с клавиатурой на экране регистрации

## До рефакторинга

```mermaid
classDiagram
    class RegistrationViewController {
        -registerTap()
        setupKeyboard()
        keyboardWillShow(notification)
        keyboardWillHide(notification)
    }
    RegistrationViewController ..> NotificationCenter : слушает клавиатуру
    RegistrationViewController ..> UIScrollView : меняет отступы
```

## После рефакторинга

```mermaid
classDiagram
    class RegistrationViewController {
        -registerTap()
        viewWillAppear(animated)
        viewWillDisappear(animated)
    }
    class KeyboardScrollObserver {
        startObserving()
        stopObserving()
        -keyboardWillShow(notification)
        -keyboardWillHide(notification)
        -setInsets(insets)
    }
    RegistrationViewController --> KeyboardScrollObserver : запускает и останавливает
    KeyboardScrollObserver ..> NotificationCenter : слушает клавиатуру
    KeyboardScrollObserver ..> UIScrollView : меняет отступы
```
