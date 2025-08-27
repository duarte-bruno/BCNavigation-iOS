import Foundation

/// A typed key that can be used to register routes in a dictionary literal fashion.
public struct BCRouteKey: Hashable, CustomStringConvertible {
    // MARK: - Init
    
    public init(_ feature: String, _ screen: String? = nil) {
        self.feature = feature
        self.screen = screen
    }
    
    // MARK: - Properties
    
    public let feature: String
    public let screen: String?

    public var description: String {
        if let screen, !screen.isEmpty { return "\(feature)/\(screen)" }
        return feature
    }
}
