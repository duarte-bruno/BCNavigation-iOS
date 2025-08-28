import SwiftUI
import Combine

@MainActor
protocol ReportViewModelProtocol: ObservableObject {
    var events: PassthroughSubject<ReportViewModelEvent, Never> { get }
    
    var title: String { get }
    
    func handleCallToAction()
}

final class ReportViewModel: ReportViewModelProtocol {

    // MARK: - Init

    init() {
        self.events = PassthroughSubject<ReportViewModelEvent, Never>()
    }

    // MARK: - Properties

    let events: PassthroughSubject<ReportViewModelEvent, Never>
    @Published var title: String = "App ReportViewModel View"

    // MARK: - Methods

    func handleCallToAction() {
        print("ReportViewModel call to action sent")
        events.send(.callToAction)
    }
}