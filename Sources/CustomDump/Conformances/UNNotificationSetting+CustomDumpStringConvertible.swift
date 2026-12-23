#if canImport(UserNotifications)
    public import UserNotifications

    @available(iOS 10, macOS 10.14, tvOS 10, watchOS 3, *)
    extension UNNotificationSetting: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .disabled:
                return "UNNotificationSetting.disabled"

            case .enabled:
                return "UNNotificationSetting.enabled"

            case .notSupported:
                return "UNNotificationSetting.notSupported"

            @unknown default:
                return "UNNotificationSetting.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
