import SwiftUI
import Combine

enum DashboardDomain {
    case dashboard
    
    @MainActor 
    func view() -> (view: AnyView, events: any Subject) {
        switch self {
        case .dashboard:
            let viewModel = DashboardViewModel()
            let view = AnyView(DashboardView(viewModel))
            return (view, viewModel.events)
        }
    }
}

