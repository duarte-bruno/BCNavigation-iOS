import SwiftUI

/// Type-erased SwiftUI view returned by route factories
public typealias BCRouteView = AnyView

/// Route builder responsible for resolving a `BCRoute` into a SwiftUI `View`.
/// Host apps should register their screens (features) and optionally sub-screens.
public final class BCRouteBuilder {
    
    // MARK: - Init
    
    private init() {}
    
    // MARK: - Properties
    
    public static let shared = BCRouteBuilder()

    /// Factories are indexed by a stable key: "feature" or "feature/screen"
    private var factories: [String: (BCRoute) -> BCRouteView] = [:]
    private let lock = NSLock()

    // MARK: - Methods

    /// Registers a factory for a feature and optional screen.
    /// - Parameters:
    ///   - feature: Feature name (e.g., "auth", "profile").
    ///   - screen: Optional screen inside the feature (e.g., "login", "details").
    ///   - factory: Closure that builds and returns the destination view for the given route.
    public func register(feature: String, screen: String? = nil, factory: @escaping (BCRoute) -> BCRouteView) {
        let key = Self.key(feature: feature, screen: screen)
        lock.lock(); defer { lock.unlock() }
        factories[key] = factory
    }

    /// Registers multiple routes at once using a dictionary mapping.
    public func register(_ routes: [BCRouteKey: (BCRoute) -> BCRouteView]) {
        lock.lock(); defer { lock.unlock() }
        for (key, factory) in routes {
            factories[key.description] = factory
        }
    }

    /// Builds a view for a given route. Resolution order:
    /// 1) exact match for feature/screen
    /// 2) fallback to feature-only
    /// - Parameter route: The `BCRoute` to resolve
    /// - Returns: `AnyView` if a factory was found, `nil` otherwise
    public func build(for route: BCRoute) -> BCRouteView? {
        let exactKey = Self.key(feature: route.feature, screen: route.screen)
        let featureKey = Self.key(feature: route.feature, screen: nil)

        lock.lock(); defer { lock.unlock() }
        if let factory = factories[exactKey] {
            return factory(route)
        }
        if let factory = factories[featureKey] {
            return factory(route)
        }
        return nil
    }

    private static func key(feature: String, screen: String?) -> String {
        if let screen, !screen.isEmpty { return "\(feature)/\(screen)" }
        return feature
    }
}
