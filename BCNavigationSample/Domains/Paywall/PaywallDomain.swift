import SwiftUI
import Combine

enum PaywallDomain {
    case offer
    
    @MainActor 
    func view() -> (view: AnyView, events: any Subject) {
        switch self {
        case .offer:
            let viewModel = OfferViewModel()
            let view = AnyView(OfferView(viewModel))
            return (view, viewModel.events)
        }
    }
}

