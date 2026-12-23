#if os(iOS) || os(macOS) || os(tvOS) || os(watchOS)
    public import Foundation

    extension NSException: CustomDumpReflectable {
        public var customDumpMirror: Mirror {
            .init(
                self,
                children: [
                    "name": self.name,
                    "reason": self.reason as Any,
                    "userInfo": self.userInfo as Any,
                ],
                displayStyle: .class
            )
        }
    }
#endif
