//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .onOpenURL { incomingURL in
            print("App was opened via URL:")
            dump(incomingURL)
            handleIncomingURL(incomingURL)
        }
    }
    
    /// Handles the incoming URL and performs validations before acknowledging.
    private func handleIncomingURL(_ url: URL) {
        guard url.scheme == "bc-navigation-sample" else {
            return
        }
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: true) else {
            print("Invalid URL")
            return
        }
        dump(components)
        dump(components.host)
        dump(components.queryItems)
    }
}

#Preview {
    ContentView()
}
