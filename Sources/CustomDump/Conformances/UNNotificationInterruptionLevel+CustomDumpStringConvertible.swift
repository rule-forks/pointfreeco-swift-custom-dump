#if canImport(UserNotifications)
    public import UserNotifications

    #if compiler(>=5.5) && !os(macOS) && !targetEnvironment(macCatalyst)
        @available(iOS 15, macOS 12, tvOS 15, watchOS 8, *)
        extension UNNotificationInterruptionLevel: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .active:
                    return "UNNotificationInterruptionLevel.active"

                case .critical:
                    return "UNNotificationInterruptionLevel.critical"

                case .passive:
                    return "UNNotificationInterruptionLevel.passive"

                case .timeSensitive:
                    return "UNNotificationInterruptionLevel.timeSensitive"

                @unknown default:
                    return "UNNotificationInterruptionLevel.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
