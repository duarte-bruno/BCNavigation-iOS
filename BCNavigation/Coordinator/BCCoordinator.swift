import SwiftUI
import Combine

/// BCCoordinator defines the base coordinator for all coordinators
@MainActor
open class BCCoordinator: ObservableObject {
    
    // MARK: - Init
    
    public init() {
        registerRoutes()
    }
    
    // MARK: - Properties
    
    /// The base router to route to another screen or feature
    @EnvironmentObject public var router: BCRouter
    
    open var featureName: String {
        "bccoordinator"   
    }
    
    /// Instances of child coordinators
    public var childCoordinators: [BCCoordinator] = []
    /// Cancellables from all ViewModel's events
    public var cancellables = Set<AnyCancellable>()
    
    // MARK: - Methods
    
    /// Defines the coordinator starting point
    /// (Override this method and return your initial Route)
    open func start() -> BCRoute {
        return .init(feature: "")
    }
    
    /// Called on init, it register all routes for this feature
    /// (Override this method and register your routes)
    open func registerRoutes() {}
}
