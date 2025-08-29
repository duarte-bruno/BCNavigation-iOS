import SwiftUI
import Combine
import BCNavigation

final class OnboardingCoordinator: BCCoordinator {
    
    // MARK: - Properties
    
    override var featureName: String {
        "onboarding"
    }
    
    // MARK: - Methods
    
    // TODO: Override start()
    
    override func registerRoutes() {
        BCRouteBuilder.shared.register([
            BCRouteKey(featureName, "introduction"): { route in self.registerIntroduction(route) }
        ])
    }
    
    private func registerIntroduction(_ route: BCRoute) -> AnyView {
        let screen = OnboardingDomain.introduction.screen()
        if let viewModel = screen.viewModel as? any IntroductionViewModelProtocol {
            viewModel.callback = { [weak self] event in
                guard let _ = self else { return }
                switch event {
                case .callToAction:
                    print("Callback received on coordinator")
                }
            }
        }
        
        return screen.view
    }
}

