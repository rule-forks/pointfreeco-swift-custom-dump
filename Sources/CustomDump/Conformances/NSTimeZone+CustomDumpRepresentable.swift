public import Foundation

extension NSTimeZone: CustomDumpRepresentable {
    public var customDumpValue: Any {
        #if os(iOS) || os(macOS) || os(tvOS) || os(watchOS)
            return self as TimeZone
        #else
            return TimeZone(identifier: self.name) as Any
        #endif
    }
}
