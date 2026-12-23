#if canImport(CoreLocation)
    public import CoreLocation

    #if compiler(>=5.4)
        extension CLAccuracyAuthorization: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .fullAccuracy:
                    return "CLAccuracyAuthorization.fullAccuracy"

                case .reducedAccuracy:
                    return "CLAccuracyAuthorization.reducedAccuracy"

                @unknown default:
                    return "CLAccuracyAuthorization.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
