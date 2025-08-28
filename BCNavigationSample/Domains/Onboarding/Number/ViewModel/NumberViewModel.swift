import SwiftUI
import Combine

@MainActor
protocol NumberViewModelProtocol: ObservableObject {
    var events: PassthroughSubject<NumberViewModelEvent, Never> { get }
    
    var title: String { get }
    
    func handleCallToAction()
}

final class NumberViewModel: NumberViewModelProtocol {

    // MARK: - Init

    init() {
        self.events = PassthroughSubject<NumberViewModelEvent, Never>()
    }

    // MARK: - Properties

    let events: PassthroughSubject<NumberViewModelEvent, Never>
    @Published var title: String = "App NumberViewModel View"

    // MARK: - Methods

    func handleCallToAction() {
        print("NumberViewModel call to action sent")
        events.send(.callToAction)
    }
}