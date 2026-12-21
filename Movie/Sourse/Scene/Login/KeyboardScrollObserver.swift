import UIKit

final class KeyboardScrollObserver: NSObject {
    private weak var scrollView: UIScrollView?

    init(scrollView: UIScrollView) {
        self.scrollView = scrollView
        super.init()
    }

    func startObserving() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow(_:)),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide(_:)),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }

    func stopObserving() {
        NotificationCenter.default.removeObserver(self)
    }

    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else {
            return
        }
        setInsets(UIEdgeInsets(top: 0, left: 0, bottom: frame.height, right: 0))
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        setInsets(.zero)
    }

    private func setInsets(_ insets: UIEdgeInsets) {
        scrollView?.contentInset = insets
        scrollView?.scrollIndicatorInsets = insets
    }
}
