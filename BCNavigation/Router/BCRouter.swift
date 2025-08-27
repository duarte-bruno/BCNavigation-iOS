import SwiftUI
import Combine

public class BCRouter: ObservableObject {
    
    // MARK: - Init
    
    public required init() {
        self.path = NavigationPath()
        self.routePath = []
    }
    
    // MARK: - Properties
    
    @Published public var path = NavigationPath()
    @Published public var sheet: BCRoute?
    @Published public var fullScreenCover: BCRoute?
    
    public var routePath: [BCRoute]
    
    // MARK: - Methods
    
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
}
