import SwiftUI

struct OfferView<ViewModel: OfferViewModelProtocol>: View {
    
    // MARK: - Init

    init(_ viewModel: ViewModel) {
        self.viewModel = viewModel
    }
    
    init() where ViewModel == OfferViewModel {
        self.viewModel = OfferViewModel()
    }

    // MARK: - Properties

    @ObservedObject fileprivate var viewModel: ViewModel

    // MARK: - Body

    var body: some View {
        VStack(spacing: 20) {
            Text(viewModel.title)
                .font(.headline)
            Button(action: {
                viewModel.handleCallToAction()
            }) {
                Text("Send call to action")
            }
            .buttonStyle(BorderedProminentButtonStyle())
        }
        .padding()
    }
}

#if DEBUG
struct OfferView_Previews: PreviewProvider {
    static var previews: some View {
        OfferView()
    }
}
#endif