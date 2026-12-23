#if canImport(CoreMotion)
    public import CoreMotion

    @available(iOS 11, watchOS 4, *)
    extension CMAuthorizationStatus: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .authorized:
                return "CMAuthorizationStatus.authorized"

            case .denied:
                return "CMAuthorizationStatus.denied"

            case .notDetermined:
                return "CMAuthorizationStatus.notDetermined"

            case .restricted:
                return "CMAuthorizationStatus.restricted"

            @unknown default:
                return "CMAuthorizationStatus.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
