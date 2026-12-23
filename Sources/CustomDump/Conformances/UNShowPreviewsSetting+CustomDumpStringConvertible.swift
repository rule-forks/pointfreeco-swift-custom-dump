#if canImport(UserNotifications)
    public import UserNotifications

    @available(iOS 11, macOS 10.14, *)
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    extension UNShowPreviewsSetting: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .always:
                return "UNShowPreviewsSetting.always"

            case .never:
                return "UNShowPreviewsSetting.never"

            case .whenAuthenticated:
                return "UNShowPreviewsSetting.whenAuthenticated"

            @unknown default:
                return "UNShowPreviewsSetting.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
