#if canImport(CoreLocation)
    public import CoreLocation

    #if compiler(>=5.9)
        @available(tvOS, unavailable)
        @available(visionOS, unavailable)
        @available(watchOS, unavailable)
        extension CLProximity: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .far:
                    return "CLProximity.far"

                case .immediate:
                    return "CLProximity.immediate"

                case .near:
                    return "CLProximity.near"

                case .unknown:
                    return "CLProximity.unknown"

                @unknown default:
                    return "CLProximity.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #elseif compiler(>=5.3)
        @available(tvOS, unavailable)
        @available(watchOS, unavailable)
        extension CLProximity: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .far:
                    return "CLProximity.far"

                case .immediate:
                    return "CLProximity.immediate"

                case .near:
                    return "CLProximity.near"

                case .unknown:
                    return "CLProximity.unknown"

                @unknown default:
                    return "CLProximity.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
