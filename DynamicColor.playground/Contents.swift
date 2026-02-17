//: A UIKit based Playground for presenting user interface
  
import UIKit
import PlaygroundSupport

var customThemeEnabled: Bool = false

let dynamicColor = UIColor { trait in
    customThemeEnabled ? .systemPink : .systemYellow
}

let titleDynamicColor = UIColor { trait in
    customThemeEnabled ? .white : .systemPink
}

class MyViewController : UIViewController {
    
    private let subLayer = CALayer()
    
    override func loadView() {
        let view = UIView()
        view.backgroundColor = .white

        let label = UILabel()
        label.frame = CGRect(x: 150, y: 200, width: 200, height: 20)
        label.text = "Hello World!"
        label.textColor = dynamicColor
        view.addSubview(label)
        
        let button = UIButton()
        button.frame = CGRect(x: 150, y: 500, width: 150, height: 44)
        button.setTitle("Am a button", for: .normal)
        button.backgroundColor = dynamicColor
        button.setTitleColor(titleDynamicColor, for: .normal)
        view.addSubview(button)
        
        subLayer.frame = CGRect(x: 50, y: 50, width: 50, height: 50)
        subLayer.backgroundColor = dynamicColor.cgColor
        view.layer.addSublayer(subLayer)
        
        self.view = view
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        subLayer.backgroundColor = dynamicColor.cgColor
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
            let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
            customThemeEnabled.toggle()

            for scene in scenes {
                for window in scene.windows {
                    if window.traitCollection.userInterfaceStyle == .dark {
                        window.overrideUserInterfaceStyle = .light
                        DispatchQueue.main.async {
                            window.overrideUserInterfaceStyle = .dark
                        }
                    } else {
                        window.overrideUserInterfaceStyle = .dark
                        DispatchQueue.main.async {
                            window.overrideUserInterfaceStyle = .light
                        }
                    }
                }
            }
        }
}
// Present the view controller in the Live View window
PlaygroundPage.current.liveView = MyViewController()
