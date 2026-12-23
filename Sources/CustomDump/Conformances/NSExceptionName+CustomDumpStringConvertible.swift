public import Foundation

extension NSExceptionName: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        self.rawValue
    }
}
