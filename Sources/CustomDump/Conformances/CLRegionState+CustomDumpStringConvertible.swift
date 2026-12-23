#if canImport(CoreLocation)
    public import CoreLocation

    #if compiler(>=5.9)
        @available(tvOS, unavailable)
        @available(visionOS, unavailable)
        @available(watchOS, unavailable)
        extension CLRegionState: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .inside:
                    return "CLRegionState.inside"

                case .outside:
                    return "CLRegionState.outside"

                case .unknown:
                    return "CLRegionState.unknown"
                }
            }
        }
    #else
        @available(tvOS, unavailable)
        @available(watchOS, unavailable)
        extension CLRegionState: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .inside:
                    return "CLRegionState.inside"

                case .outside:
                    return "CLRegionState.outside"

                case .unknown:
                    return "CLRegionState.unknown"
                }
            }
        }
    #endif
#endif
