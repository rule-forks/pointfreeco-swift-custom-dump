public import Foundation

extension NSCalendar: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as Calendar
    }
}
