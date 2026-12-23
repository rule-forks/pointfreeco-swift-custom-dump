public import Foundation

extension NSURLQueryItem: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as URLQueryItem
    }
}
