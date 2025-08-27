import Foundation

enum BCNavigationError: Error {
    case invalidDeeplinkURL(_ url: URL)
}
