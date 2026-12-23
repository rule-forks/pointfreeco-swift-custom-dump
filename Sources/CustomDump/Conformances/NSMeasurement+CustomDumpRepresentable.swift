public import Foundation

@available(iOS 10, macOS 10.12, tvOS 10, watchOS 3, *)
extension NSMeasurement: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self as Measurement
    }
}
