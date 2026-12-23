public import Foundation

extension Decimal: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        self.description
    }
}
