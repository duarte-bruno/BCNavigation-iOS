import SwiftUI
import Combine

/// BCCoordinator defines the base coordinator for all coordinators
@MainActor
open class BCCoordinator: ObservableObject {
    
    /// The base router to route to another screen or feature
    @EnvironmentObject public var router: BCRouter
    
    /// Instances of child coordinators
    public var childCoordinators: [BCCoordinator] = []
    
    /// Defines the coordinator starting point
    /// (Override this method and return your Route)
    open func start() -> BCRoute {
        return .init(feature: "")
    }
}
