import Foundation

extension Array where Element == URLQueryItem {
    func toDictionary() -> [String: Any] {
        var dictionary = [String: Any]()
        for queryItem in self {
            guard let value = queryItem.value else { continue } // Ensure value exists
            
            // Handle potential array values (e.g., "key[]" syntax)
            if queryItem.name.contains("[]") {
                let key = queryItem.name.replacingOccurrences(of: "[]", with: "")
                var array = dictionary[key] as? [Any] ?? []
                array.append(value)
                dictionary[key] = array
            } else {
                dictionary[queryItem.name] = value
            }
        }
        return dictionary
    }
}
