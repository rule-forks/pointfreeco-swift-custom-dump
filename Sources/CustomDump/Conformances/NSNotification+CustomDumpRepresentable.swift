#if !os(WASI)
    public import Foundation

    extension NSNotification: CustomDumpRepresentable {
        public var customDumpValue: Any {
            self as Notification
        }
    }
#endif
