#if canImport(UserNotifications)
    public import UserNotifications

    @available(iOS 10, macOS 10.14, tvOS 10, watchOS 3, *)
    extension UNNotificationPresentationOptions: CustomDumpReflectable {
        @diagnose(DeprecatedDeclaration, as: ignored, reason: "Apple deprecates alert; the upstream still names it")
        public var customDumpMirror: Mirror {
            struct Option: CustomDumpStringConvertible {
                var rawValue: UNNotificationPresentationOptions
                var customDumpDescription: String {
                    if self.rawValue == .alert {
                        return "UNNotificationPresentationOptions.alert"
                    }
                    if self.rawValue == .badge {
                        return "UNNotificationPresentationOptions.badge"
                    }
                    if #available(iOS 14, macOS 11, tvOS 14, watchOS 7, *), self.rawValue == .banner {
                        return "UNNotificationPresentationOptions.banner"
                    }
                    if #available(iOS 14, macOS 11, tvOS 14, watchOS 7, *), self.rawValue == .list {
                        return "UNNotificationPresentationOptions.list"
                    }
                    if self.rawValue == .sound {
                        return "UNNotificationPresentationOptions.sound"
                    }
                    return "UNNotificationPresentationOptions(rawValue: \(self.rawValue))"
                }
            }

            var options = self
            var children: [Option] = []
            var allCases: [UNNotificationPresentationOptions] = [.alert, .badge]
            if #available(iOS 14, macOS 11, tvOS 14, watchOS 7, *) {
                allCases.append(contentsOf: [.banner, .list])
            }
            allCases.append(.sound)
            for option in allCases {
                if options.contains(option) {
                    children.append(.init(rawValue: option))
                    options.subtract(option)
                }
            }
            if !options.isEmpty {
                children.append(.init(rawValue: options))
            }

            return .init(
                self,
                unlabeledChildren: children,
                displayStyle: .set
            )
        }
    }
#endif
