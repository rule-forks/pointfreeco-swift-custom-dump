public import Foundation

extension UUID: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        "UUID(\(self.uuidString))"
    }
}
