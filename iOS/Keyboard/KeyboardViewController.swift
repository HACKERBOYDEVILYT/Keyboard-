import UIKit

final class KeyboardViewController: UIInputViewController {
    private var isBangla = true
    private let banglaRows = ["অ আ ই ঈ উ ঊ এ ঐ ও ঔ", "ক খ গ ঘ ঙ চ ছ জ ঝ ঞ", "ট ঠ ড ঢ ণ ত থ দ ধ ন", "প ফ ব ভ ম য র ল শ ষ স হ"]
    private let englishRows = ["q w e r t y u i o p", "a s d f g h j k l", "z x c v b n m"]
    private let keyColor = UIColor(red: 0.15, green: 0.17, blue: 0.24, alpha: 1)
    private let accentColor = UIColor(red: 0.43, green: 0.34, blue: 0.96, alpha: 1)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.055, green: 0.065, blue: 0.095, alpha: 1)
        buildKeyboard()
    }

    private func buildKeyboard() {
        let root = UIStackView()
        root.axis = .vertical
        root.spacing = 8
        root.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(root)
        NSLayoutConstraint.activate([
            root.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5),
            root.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -5),
            root.topAnchor.constraint(equalTo: view.topAnchor, constant: 9),
            root.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8)
        ])

        let toolbar = UIStackView()
        toolbar.axis = .horizontal
        toolbar.distribution = .equalSpacing
        let brand = UILabel()
        brand.text = "KEYNOVA"
        brand.font = .systemFont(ofSize: 13, weight: .black)
        brand.textColor = .white
        toolbar.addArrangedSubview(brand)
        toolbar.addArrangedSubview(makeButton(isBangla ? "বাংলা" : "English", color: accentColor, action: #selector(toggleLanguage)))
        root.addArrangedSubview(toolbar)
        toolbar.heightAnchor.constraint(equalToConstant: 30).isActive = true

        for row in (isBangla ? banglaRows : englishRows) {
            let line = UIStackView()
            line.axis = .horizontal
            line.spacing = 4
            line.distribution = .fillEqually
            for key in row.split(separator: " ") {
                let button = makeButton(String(key), color: keyColor, action: #selector(insertKey(_:)))
                button.accessibilityLabel = String(key)
                line.addArrangedSubview(button)
            }
            root.addArrangedSubview(line)
            line.heightAnchor.constraint(equalToConstant: 42).isActive = true
        }

        let controls = UIStackView()
        controls.axis = .horizontal
        controls.spacing = 4
        controls.distribution = .fillProportionally
        controls.addArrangedSubview(makeButton("🌐", color: keyColor, action: #selector(nextKeyboard)))
        controls.addArrangedSubview(makeButton("বাংলা/EN", color: keyColor, action: #selector(toggleLanguage)))
        controls.addArrangedSubview(makeButton("⌫", color: keyColor, action: #selector(deleteBackward)))
        controls.addArrangedSubview(makeButton("space", color: keyColor, action: #selector(insertSpace)))
        controls.addArrangedSubview(makeButton("↵", color: accentColor, action: #selector(insertNewline)))
        root.addArrangedSubview(controls)
        controls.heightAnchor.constraint(equalToConstant: 42).isActive = true
    }

    private func makeButton(_ title: String, color: UIColor, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: title.count > 2 ? 14 : 18, weight: .semibold)
        button.backgroundColor = color
        button.layer.cornerRadius = 7
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }

    @objc private func insertKey(_ sender: UIButton) {
        guard let value = sender.accessibilityLabel else { return }
        textDocumentProxy.insertText(value)
    }
    @objc private func toggleLanguage() {
        isBangla.toggle()
        view.subviews.forEach { $0.removeFromSuperview() }
        buildKeyboard()
    }
    @objc private func nextKeyboard() { advanceToNextInputMode() }
    @objc private func deleteBackward() { textDocumentProxy.deleteBackward() }
    @objc private func insertSpace() { textDocumentProxy.insertText(" ") }
    @objc private func insertNewline() { textDocumentProxy.insertText("\n") }
}
