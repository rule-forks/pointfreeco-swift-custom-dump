public import Foundation

extension NSURLComponents: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as URLComponents
    }
}
