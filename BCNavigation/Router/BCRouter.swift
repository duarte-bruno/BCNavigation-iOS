import SwiftUI
import Combine

open class BCRouter: ObservableObject {
    
    // MARK: - Init
    
    /// Initialize the router for your application
    /// - Parameters:
    ///   - firstRoute: First route to show on the application initialization (Make sure this route exists or it might couse a crash)
    ///   - notFoundRoute: Route to be presented if a route is not found (Make sure this route exists or it might couse a crash)
    public required init(firstRoute: BCRoute, notFoundRoute: BCRoute) {
        self.path = NavigationPath()
        self.routePath = []
        self.firstRoute = firstRoute
        self.notFoundRoute = notFoundRoute
    }
    
    // MARK: - Properties
    
    @Published public var path = NavigationPath()
    @Published public var sheet: BCRoute?
    @Published public var fullScreenCover: BCRoute?
    
    public var routePath: [BCRoute]
    public var firstRoute: BCRoute
    public var notFoundRoute: BCRoute
    
    // MARK: - Methods
    
    public func start() -> AnyView {
        routePath = [firstRoute]
        return buildView(for: firstRoute)
    }
    
    public func navigate(to route: BCRoute) {
        switch route.presentationMode {
        case .push:
            path.append(route)
        case .sheet:
            sheet = route
        case .fullScreenCover:
            fullScreenCover = route
        }

        routePath.append(route)
    }
    
    public func navigateBack() {
        guard let topRoute = routePath.last else { return }

        switch topRoute.presentationMode {
        case .push:
            if !path.isEmpty {
                path.removeLast()
            }
        case .sheet:
            sheet = nil
        case .fullScreenCover:
            fullScreenCover = nil
        }
        routePath.removeLast()
    }
    
    public func navigateToRoot() {
        sheet = nil
        fullScreenCover = nil
        if routePath.count > 1 {
            path.removeLast(routePath.count - 1)
            routePath.removeLast(routePath.count - 1)
        }
    }
    
    public func navigateBack(to route: BCRoute) {
        guard let index = routePath.lastIndex(of: route) else { return }

        // Remove all routes above the target route
        let routesToRemove = routePath.count - (index + 1)

        for _ in 0..<routesToRemove {
            guard let topRoute = routePath.last else { break }
            switch topRoute.presentationMode {
            case .push:
                if !path.isEmpty {
                    path.removeLast()
                }
            case .sheet:
                sheet = nil
            case .fullScreenCover:
                fullScreenCover = nil
            }
            routePath.removeLast()
        }
    }
    
    public func buildView(for route: BCRoute) -> AnyView {
        let view: AnyView
        
        if let newView = BCRouteBuilder.shared.build(for: route) {
            view = newView
        } else if let newView = BCRouteBuilder.shared.build(for: notFoundRoute) {
            view = newView
        } else {
            fatalError("Cant build view for route: \(route)")                
        }
        
        return view
    }
}
