public import Foundation

extension NSPredicate: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        self.debugDescription
    }
}
