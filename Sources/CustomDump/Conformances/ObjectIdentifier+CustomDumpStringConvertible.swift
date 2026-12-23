import Foundation

extension ObjectIdentifier: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        self.debugDescription
            .replacingOccurrences(of: "0x0*", with: "0x", options: .regularExpression)
    }
}
