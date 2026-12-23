public import Foundation

extension NSDate: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as Date
    }
}
