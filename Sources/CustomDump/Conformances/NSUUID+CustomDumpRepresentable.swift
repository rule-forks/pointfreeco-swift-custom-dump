public import Foundation

extension NSUUID: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as UUID
    }
}
