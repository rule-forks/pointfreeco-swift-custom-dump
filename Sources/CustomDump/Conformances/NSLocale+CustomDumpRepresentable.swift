public import Foundation

extension NSLocale: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as Locale
    }
}
