#if canImport(GameKit) && compiler(<5.7.1)
    import GameKit

    #if !os(watchOS)
        extension GKPlayer.PhotoSize: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .normal:
                    return "GKPlayer.PhotoSize.normal"

                case .small:
                    return "GKPlayer.PhotoSize.small"

                @unknown default:
                    return "GKPlayer.PhotoSize.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
