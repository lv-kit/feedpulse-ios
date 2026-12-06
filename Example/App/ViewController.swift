import Feedpulse
import UIKit

/// 該当箇所ピッカー（`Feedpulse.pickTarget`）の動作確認用画面。
/// Feedpulse のサーバーには接続しない。
final class ViewController: UIViewController {
    private let resultLabel = UILabel()
    private var session: FeedpulsePickerSession?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Feedpulse"

        let checkout = makeButton(title: "購入する", id: "checkout_button", action: #selector(noop))

        let email = UITextField()
        email.placeholder = "Email"
        email.borderStyle = .roundedRect
        email.accessibilityIdentifier = "email_field"
        email.accessibilityLabel = "Email"

        let pick = makeButton(title: "該当箇所を選ぶ", id: "pick_button", action: #selector(pickTapped))
        let cancel = makeButton(title: "2秒後に選択を中止", id: "cancel_button", action: #selector(cancelTapped))

        resultLabel.text = "（未選択）"
        resultLabel.numberOfLines = 0
        resultLabel.accessibilityIdentifier = "result_label"

        let stack = UIStackView(arrangedSubviews: [checkout, email, pick, cancel, resultLabel])
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
        ])
    }

    private func makeButton(title: String, id: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.accessibilityIdentifier = id
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }

    @objc private func noop() {}

    @objc private func pickTapped() {
        resultLabel.text = "結果: 選択中"
        session = Feedpulse.pickTarget(screenName: "Example") { [weak self] result in
            switch result {
            case .success(let target):
                self?.resultLabel.text = target.jsonString
            case .failure(let error):
                self?.resultLabel.text = error == .cancelled ? "結果: cancelled" : "結果: \(error)"
            }
        }
    }

    /// ピッカーの全面オーバーレイはタップを受けるため、画面上のボタンからは中止できない。
    /// 先にこのボタンで中止を予約してから、ピッカーを起動する。
    @objc private func cancelTapped() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            Feedpulse.cancelPicker()
        }
    }
}
