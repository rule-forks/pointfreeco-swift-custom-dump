public import Foundation

extension NSValue: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        self.debugDescription
    }
}
