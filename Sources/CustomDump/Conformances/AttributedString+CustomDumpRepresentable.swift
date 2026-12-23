#if compiler(>=5.5) && !targetEnvironment(macCatalyst) && (os(iOS) || os(tvOS) || os(watchOS))
    public import Foundation

    @available(iOS 15, macOS 12, tvOS 15, watchOS 8, *)
    extension AttributedString: CustomDumpRepresentable {
        public var customDumpValue: Any {
            NSAttributedString(self).string
        }
    }
#endif
