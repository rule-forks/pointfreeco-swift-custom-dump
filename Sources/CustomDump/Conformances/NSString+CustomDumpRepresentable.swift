public import Foundation

extension NSString: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as String
    }
}
