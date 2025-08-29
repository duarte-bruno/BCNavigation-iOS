import SwiftUI

// MARK: - Inside the framework

protocol Route {
    var controller: String { get }
    var actions: [Action] { get }
    var start: Action { get }
    var view: AnyView? { get }
}

protocol Action {
    var name: String { get }
    var params: [String: Any] { get }
    
    func build() -> AnyView
}

class Router: ObservableObject {
    
    private init() {}
    
    let shared: Router = .init()
    
    @Published var currentRoute: Route?
    
}

// MARK: - Inside the app

enum AppRoutes: String, Identifiable, CaseIterable {
    case onboarding
    
    var id: String {
        rawValue
    }
}

struct teste {
    var routes: [String] = AppRoutes.allCases.map( \.rawValue )
}
