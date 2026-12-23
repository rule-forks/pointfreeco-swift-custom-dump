#if canImport(UserNotifications)
    public import UserNotifications

    @available(iOS 10, macOS 10.14, *)
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    extension UNAlertStyle: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .alert:
                return "UNAlertStyle.alert"

            case .banner:
                return "UNAlertStyle.banner"

            case .none:
                return "UNAlertStyle.none"

            @unknown default:
                return "UNAlertStyle.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
