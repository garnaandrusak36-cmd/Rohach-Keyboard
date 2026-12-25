
import UIKit

class KeyboardViewController: UIInputViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupKeyboard()
    }

    private func setupKeyboard() {
        view.backgroundColor = UIColor(
            red: 0.08, green: 0.09, blue: 0.12, alpha: 1
        )

        let title = UILabel()
        title.text = "ROHACH TRANSLATE"
        title.textColor = .white
        title.textAlignment = .center
        title.font = .boldSystemFont(ofSize: 17)

        let translate = UIButton(type: .system)
        translate.setTitle("TRANSLATE", for: .normal)
        translate.titleLabel?.font = .boldSystemFont(ofSize: 18)
        translate.setTitleColor(.black, for: .normal)
        translate.backgroundColor = UIColor(
            red: 0.64, green: 0.90, blue: 0.20, alpha: 1
        )
        translate.layer.cornerRadius = 12
        translate.addTarget(
            self,
            action: #selector(translateText),
            for: .touchUpInside
        )

        let layout = UIStackView(
            arrangedSubviews: [title, translate]
        )
        layout.axis = .vertical
        layout.spacing = 18
        layout.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(layout)

        NSLayoutConstraint.activate([
            layout.topAnchor.constraint(
                equalTo: view.topAnchor, constant: 20
            ),
            layout.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 15
            ),
            layout.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -15
            ),
            translate.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc private func translateText() {
        // Translation service will be connected next.
    }
}
