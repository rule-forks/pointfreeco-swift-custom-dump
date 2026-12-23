public import Foundation

extension Locale: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        "Locale(\(self.identifier))"
    }
}
