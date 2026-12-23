public import Foundation

extension NSError: CustomDumpReflectable {
    public var customDumpMirror: Mirror {
        let swiftError = self as any Swift.Error
        guard type(of: swiftError) is AnyClass, swiftError as AnyObject === self else {
            return Mirror(reflecting: swiftError)
        }
        return Mirror(
            self,
            children: [
                "domain": self.domain,
                "code": self.code,
                "userInfo": self.userInfo,
            ],
            displayStyle: .class
        )
    }
}
