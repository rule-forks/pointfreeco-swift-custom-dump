public import Foundation

extension URL: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        "URL(\(self.absoluteString))"
    }
}
