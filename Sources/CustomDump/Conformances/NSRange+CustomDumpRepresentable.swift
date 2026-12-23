public import Foundation

extension NSRange: CustomDumpRepresentable {
    public var customDumpValue: Any {
        Range(self) as Any
    }
}
