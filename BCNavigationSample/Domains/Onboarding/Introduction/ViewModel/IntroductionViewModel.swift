import SwiftUI
import Combine

@MainActor
protocol IntroductionViewModelProtocol: ObservableObject {
    var events: PassthroughSubject<IntroductionEvent, Never> { get }
    
    var title: String { get }
    
    func handleCallToAction()
}

final class IntroductionViewModel: IntroductionViewModelProtocol {

    // MARK: - Init
    
    init() {
        self.events = PassthroughSubject<IntroductionEvent, Never>()
    }

    // MARK: - Properties

    let events: PassthroughSubject<IntroductionEvent, Never>
    @Published var title: String = "App Introduction View"

    // MARK: - Methods
    
    func handleCallToAction() {
        print("Introduction call to action sent")
        events.send(.callToAction)
    }
}
