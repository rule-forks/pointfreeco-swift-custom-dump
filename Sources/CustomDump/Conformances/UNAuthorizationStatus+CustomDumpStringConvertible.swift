#if canImport(UserNotifications)
    public import UserNotifications

    @available(iOS 10, macOS 10.14, tvOS 10, watchOS 3, *)
    extension UNAuthorizationStatus: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .authorized:
                return "UNAuthorizationStatus.authorized"

            case .denied:
                return "UNAuthorizationStatus.denied"

            case .ephemeral:
                return "UNAuthorizationStatus.ephemeral"

            case .notDetermined:
                return "UNAuthorizationStatus.notDetermined"

            case .provisional:
                return "UNAuthorizationStatus.provisional"

            @unknown default:
                return "UNAuthorizationStatus.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
