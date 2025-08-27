import SwiftUI

/// BCRouterView is the initial view that should be called as your first app screen
public struct BCRouterView: View {
    @ObservedObject private var router: BCRouter
    
    public init(router: BCRouter) {
        self.router = router
    }
    
    public var body: some View {
        NavigationStack(path: $router.path) {
            router.start()
                .navigationDestination(for: BCRoute.self) { route in
                    router.buildView(for: route)
                }
                .sheet(item: $router.sheet) { route in
                    router.buildView(for: route)
                }
                .fullScreenCover(item: $router.fullScreenCover) { route in
                    router.buildView(for: route)
                }
        }
    }
}
