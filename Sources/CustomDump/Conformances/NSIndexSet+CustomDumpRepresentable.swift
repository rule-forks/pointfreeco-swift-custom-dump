public import Foundation

extension NSIndexSet: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as IndexSet
    }
}
