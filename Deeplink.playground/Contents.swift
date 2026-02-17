import UIKit

/// Intent cases describe actions which should be performed.
public struct DeepLink<Intent> {
    public let intent: Intent
}

/// State of deep link handling
public enum DeepLinkHandling<Intent>: CustomStringConvertible {

    /// Return this state if deeplink successfully handled
    case opened(DeepLink<Intent>, ((Bool) -> Void)?)

    /// Return this state if deeplink was rejected because it can't be handeled, with optional error
    case rejected(DeepLink<Intent>, Error?)

    /// Return this state if deeplink handling delayed because more data is needed
    case delayed(DeepLink<Intent>, Bool, ((Bool) -> Void)?)

    /// Return this state if deeplink was passed through to some other handler
    case passedThrough(DeepLink<Intent>, ((Bool) -> AnyDeepLinkHandler<Intent>)?)

    ///
    public var description: String {
        switch self {
        case .opened(let deeplink, _):
            return "Opened deeplink \(deeplink)"
        case .rejected(let deeplink, let reason):
            return "Rejected deeplink \(deeplink) for reason : \(reason?.localizedDescription ?? "unknown")"
        case .delayed(let deeplink, _, _):
            return "Delayed deeplink \(deeplink)"
        case .passedThrough(let deeplink, _):
            return "Passed through deeplink \(deeplink))"
        }
    }

}

/// Set of requirements for view controller (typically) to implement in order to take part in deep link handling process
public protocol DeepLinkHandler: AnyObject {
    ///
    associatedtype Intent

    /// Current state of deeplink handling
    var deeplinkHandling: DeepLinkHandling<Intent>? { get set }

    /// Handle deeplink and return next state
    func open(deeplink: DeepLink<Intent>, animated: Bool) -> DeepLinkHandling<Intent>
}

extension DeepLinkHandler {

    /// Attempts to handle deeplink and updates its state.
    public func open(deeplink: DeepLink<Intent>, animated: Bool) {
        let result = open(deeplink: deeplink, animated: animated)
        deeplinkHandling = result

        switch result {
        case let .opened(_, sideEffect?):
            sideEffect(animated)
        case let .delayed(_, _, sideEffect?):
            sideEffect(animated)
            return
        case let .passedThrough(deeplink, sideEffect?):
            let handler = sideEffect(animated)
            handler.open(deeplink: deeplink, animated: animated) as Void
        default: break
        }
    }

    /// Call to complete deeplink handling if it was delayed
    public func complete(deeplinkHandling: DeepLinkHandling<Intent>?) {
        if case let .delayed(deeplink, animated, _)? = deeplinkHandling {
            open(deeplink: deeplink, animated: animated) as Void
        }
    }
}

/// Wrapper used to refere handler with Intent associated type
open class AnyDeepLinkHandler<Intent>: DeepLinkHandler {

    open var deeplinkHandling: DeepLinkHandling<Intent>? {
        didSet {
            _setDeeplinkHandling(deeplinkHandling)
        }
    }

    private let _open: (DeepLink<Intent>, Bool) -> DeepLinkHandling<Intent>
    private let _setDeeplinkHandling: (DeepLinkHandling<Intent>?) -> Void

    public init() {
        guard type(of: self) != AnyDeepLinkHandler<Intent>.self else {
            fatalError("Use init(_:) to create AnyDeepLinkHandler that wraps another handler")
        }
        self._open = { _, _ in
            fatalError("Do not call `super.open(deeplink:animated:) -> DeepLinkHandling<Intent>` when inheriting from AnyDeepLinkHandler")
        }
        self._setDeeplinkHandling = { _ in }
    }

    /// Use this initialiser to wrap instances that are not subclasses of `AnyDeepLinkHandler`.
    public init<Handler: DeepLinkHandler>(_ handler: Handler) where Handler.Intent == Intent {
        self._setDeeplinkHandling = { [unowned handler] deeplinkHandling in
            handler.deeplinkHandling = deeplinkHandling
        }
        self._open = { [unowned handler] in
            let handling = handler.open(deeplink: $0, animated: $1)
            switch handling {
            case let .delayed(deeplink, animated, effect):
                return .delayed(deeplink, animated, effect)
            case let .opened(deeplink, effect):
                return .opened(deeplink, effect)
            case let .passedThrough(deeplink, effect):
                return .passedThrough(deeplink, effect.map({ effect in { AnyDeepLinkHandler(effect($0)) }}))
            case let .rejected(deeplink, effect):
                return .rejected(deeplink, effect)
            }
        }
    }

    open func open(deeplink: DeepLink<Intent>, animated: Bool) -> DeepLinkHandling<Intent> {
        return _open(deeplink, animated)
    }
}

public protocol DeepLinkRouter {
    /// Type of intent handled by router
    associatedtype Intent

    /// Reference to root deeplink handler
    var rootDeepLinkHandler: AnyDeepLinkHandler<Intent>? { get }
}

extension DeepLinkRouter {

    /// Return true if url can be parsed to Intent and opens it with `rootDeepLinkHandler`
    @discardableResult
    public func open(intent: Intent) -> Bool {
        let deeplink = DeepLink(intent: intent)
        rootDeepLinkHandler?.open(deeplink: deeplink, animated: true) as Void?
        return true
    }

}
