import Foundation

/// BCRoute defines a route to a specific feature or screen of the application
public struct BCRoute: Hashable, Identifiable {
    
    // MARK: - Init
    
    /// Initializes using a URL (convenience init for deeplinks)
    /// - Parameter url: The route URL
    public init(url: URL) throws {
        guard 
            let components = URLComponents(url: url, resolvingAgainstBaseURL: true),
            let host = components.host
        else {
            throw BCNavigationError.invalidDeeplinkURL(url)
        }
        
        self.feature = host
        
        if let path = components.path.split(separator: "/").first {
            self.screen = String(path)
        }
       
        if let queryItems = components.queryItems {
            self.params = queryItems.toDictionary()
        }
    }
    
    /// Convenience initializer for non-url creation.
    public init(feature: String, screen: String? = nil, params: [String: Any]? = nil) {
        self.feature = feature
        self.screen = screen
        self.params = params
    }
    
    // MARK: - Properties
    
    /// Defines de route ID
    public var id: Int {
        self.hashValue
    }
    /// Defines the feature to route
    public var feature: String
    /// Defines the screen inside this route feature
    public var screen: String? = nil
    /// Defines the params used to build the feature or screen
    public var params: [String: Any]? = nil
    
    /// Defines the presentation mode using the "presentationMode" key from params (default value is .push).
    var presentationMode: BCRoutePresentationMode {
        guard 
            let params = params,
            let presentationModeString = params["presentationMode"] as? String,
            let mode = BCRoutePresentationMode(rawValue: presentationModeString)
        else { 
            return .push 
        }
        
        return mode
    }
    
    // MARK: - Methods
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine("\(feature)\(screen != nil ? "/\(screen!)" : "")")
    }
    
    public static func == (lhs: BCRoute, rhs: BCRoute) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
}

/// BCRoutePresentationMode defines the different modes in which a screen can be presented in the app.
public enum BCRoutePresentationMode: String {
    case push
    case sheet
    case fullScreenCover
}
