#if canImport(CoreLocation)
    public import CoreLocation

    extension CLAuthorizationStatus: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .authorizedAlways:
                return "CLAuthorizationStatus.authorizedAlways"

            case .authorizedWhenInUse:
                return "CLAuthorizationStatus.authorizedWhenInUse"

            case .denied:
                return "CLAuthorizationStatus.denied"

            case .notDetermined:
                return "CLAuthorizationStatus.notDetermined"

            case .restricted:
                return "CLAuthorizationStatus.restricted"

            @unknown default:
                return "CLAuthorizationStatus.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
