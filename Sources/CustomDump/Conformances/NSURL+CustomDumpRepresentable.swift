public import Foundation

extension NSURL: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as URL
    }
}
