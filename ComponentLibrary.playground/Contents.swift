//: A UIKit based Playground for presenting user interface
  
import UIKit
import PlaygroundSupport

// MARK: - Button
public class Button: UIButton {
    var action: (() -> Void)?
    
    init(action: @escaping () -> Void) {
        self.action = action
        super.init(frame: .zero)
        addTarget(self, action: #selector(didTap), for: .touchUpInside)
    }
    
    @objc func didTap() {
        print("clicked")
        action?()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Views
enum Views {
    static func view(_ backgroundColor: UIColor) -> UIView {
        let view = UIView()
        view.backgroundColor = backgroundColor
        
        return view
    }
    
    static func button(_ text: String, action: @escaping () ->() = {  }) -> Button {
        let button = Button(action: action)
        button.setTitle(text, for: .normal)
        button.backgroundColor = .red
        
        return button
    }
    
    static func title(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        
        return label
    }
}

// MARK: - Layout
enum Layout {
    static func makeCard(background: UIView, cardItems: [UIView]) -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(background)

        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        cardItems.forEach { stackView.addArrangedSubview($0) }
        background.addSubview(stackView)

        NSLayoutConstraint.activate([
//            background.topAnchor.constraint(equalTo: view.topAnchor),
//            background.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            background.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            background.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
//            stackView.topAnchor.constraint(equalTo: background.topAnchor),
//            stackView.leadingAnchor.constraint(equalTo: background.leadingAnchor),
//            stackView.bottomAnchor.constraint(equalTo: background.bottomAnchor),
//            stackView.trailingAnchor.constraint(equalTo: background.trailingAnchor),
        ])
        
        return view
    }
}

// MARK: - Component
class Component<Model, Event> {
    public var view: UIView
    public var update: (Model) -> Void
    public var onEvent: (@escaping (Event) -> Void) -> Void
    
    init(
        viewBuiler: @escaping () -> UIView,
        update: @escaping (Model) -> Void,
        eventBinding: @escaping (@escaping (Event) -> Void) -> Void
    ) {
        self.view = viewBuiler()
        self.update = update
        self.onEvent = eventBinding
    }
}

// MARK: - Component
struct Product {
    let productName: String
}

enum Action {
    case buy
}



enum Components {
    enum Card {
        static func makeCard() -> Component<Product, Action> {
            let view = Views.view(.red)
            let button = Views.button("Buy")
            let title = Views.title("iPhone 14Pro")
            
            return Component {
                // create view
                return Layout.makeCard(
                    background: view,
                    cardItems: [title, button]
                )
            } update: { model in
                // update model
                title.text = model.productName
                button.setTitle("Buy \(model.productName)", for: .normal)
            } eventBinding: { eventHandler in
                // bind events
                button.action = { eventHandler(.buy) }
            }

        }
    }
}



class MyViewController : UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.backgroundColor = .green

        let model = Product(productName: "iPhone 14 Pro Max")

        let card = Components.Card.makeCard()
        card.update(model)
        card.onEvent { event in
            switch event {
            case .buy:
                print("wants to buy")
            }

        }


        view.addSubview(card.view)
        card.view.frame = CGRect(x: 0, y: 0, width: 100, height: 200)

    }
}
// Present the view controller in the Live View window
PlaygroundPage.current.liveView = MyViewController()
