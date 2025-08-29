import SwiftUI
import Combine

@MainActor
protocol IntroductionViewModelProtocol: ObservableObject {
    var callback: ((IntroductionEvent) -> Void)? { get set }
    
    var title: String { get }
    
    func handleCallToAction()
}

final class IntroductionViewModel: IntroductionViewModelProtocol {

    // MARK: - Init

    // MARK: - Properties

    var callback: ((IntroductionEvent) -> Void)?
    @Published var title: String = "App Introduction View"

    // MARK: - Methods
    
    func handleCallToAction() {
        print("Introduction call to action sent")
        callback?(.callToAction)
    }
}
