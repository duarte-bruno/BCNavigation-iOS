import SwiftUI
import Combine

@MainActor
protocol OfferViewModelProtocol: ObservableObject {
    var events: PassthroughSubject<OfferViewModelEvent, Never> { get }
    
    var title: String { get }
    
    func handleCallToAction()
}

final class OfferViewModel: OfferViewModelProtocol {

    // MARK: - Init

    init() {
        self.events = PassthroughSubject<OfferViewModelEvent, Never>()
    }

    // MARK: - Properties

    let events: PassthroughSubject<OfferViewModelEvent, Never>
    @Published var title: String = "App OfferViewModel View"

    // MARK: - Methods

    func handleCallToAction() {
        print("OfferViewModel call to action sent")
        events.send(.callToAction)
    }
}
