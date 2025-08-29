import SwiftUI
import Combine

enum OnboardingDomain {
    case introduction
    
    @MainActor 
    func screen() -> (view: AnyView, viewModel: AnyObject) {
        switch self {
        case .introduction:
            let viewModel = IntroductionViewModel()
            let view = AnyView(IntroductionView(viewModel))
            return (view, viewModel)
        }
    }
}
