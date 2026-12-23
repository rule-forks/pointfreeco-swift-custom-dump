public import Foundation

extension NSIndexPath: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as IndexPath
    }
}
