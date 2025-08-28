import SwiftUI
import Combine

@MainActor
protocol DashboardViewModelProtocol: ObservableObject {
    var events: PassthroughSubject<DashboardViewModelEvent, Never> { get }
    
    var title: String { get }
    
    func handleCallToAction()
}

final class DashboardViewModel: DashboardViewModelProtocol {

    // MARK: - Init

    init() {
        self.events = PassthroughSubject<DashboardViewModelEvent, Never>()
    }

    // MARK: - Properties

    let events: PassthroughSubject<DashboardViewModelEvent, Never>
    @Published var title: String = "App DashboardViewModel View"

    // MARK: - Methods

    func handleCallToAction() {
        print("DashboardViewModel call to action sent")
        events.send(.callToAction)
    }
}
