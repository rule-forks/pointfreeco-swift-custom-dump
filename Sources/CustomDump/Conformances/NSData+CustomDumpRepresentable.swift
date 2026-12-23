public import Foundation

extension NSData: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as Data
    }
}
