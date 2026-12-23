#if os(iOS) || os(macOS) || os(tvOS) || os(watchOS)
    public import Foundation

    extension NSExpression: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            self.debugDescription
        }
    }
#endif
