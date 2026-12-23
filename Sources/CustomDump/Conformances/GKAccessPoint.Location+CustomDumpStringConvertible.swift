#if canImport(GameKit) && compiler(<5.7.1)
    import GameKit

    #if !os(watchOS)
        #if compiler(>=5.5)
            @available(iOS 14, macOS 11, macCatalyst 14, tvOS 14, *)
            extension GKAccessPoint.Location: CustomDumpStringConvertible {
                public var customDumpDescription: String {
                    switch self {
                    case .bottomLeading:
                        return "GKAccessPoint.Location.bottomLeading"

                    case .bottomTrailing:
                        return "GKAccessPoint.Location.bottomTrailing"

                    case .topLeading:
                        return "GKAccessPoint.Location.topLeading"

                    case .topTrailing:
                        return "GKAccessPoint.Location.topTrailing"

                    @unknown default:
                        return "GKAccessPoint.Location.(@unknown default, rawValue: \(self.rawValue))"
                    }
                }
            }
        #endif
    #endif
#endif
