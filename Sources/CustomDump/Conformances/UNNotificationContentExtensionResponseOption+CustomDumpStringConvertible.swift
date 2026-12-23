#if canImport(UserNotificationsUI)
    public import UserNotificationsUI

    @available(iOS 10, macCatalyst 14, macOS 11, *)
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    extension UNNotificationContentExtensionResponseOption: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .dismiss:
                return "UNNotificationContentExtensionResponseOption.dismiss"

            case .dismissAndForwardAction:
                return "UNNotificationContentExtensionResponseOption.dismissAndForwardAction"

            case .doNotDismiss:
                return "UNNotificationContentExtensionResponseOption.doNotDismiss"

            @unknown default:
                return
                    "UNNotificationContentExtensionResponseOption.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
