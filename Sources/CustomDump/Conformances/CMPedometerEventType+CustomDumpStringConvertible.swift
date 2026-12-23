#if canImport(CoreMotion)
    public import CoreMotion

    @available(iOS 10, watchOS 3, *)
    extension CMPedometerEventType: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .pause:
                return "CMPedometerEventType.pause"

            case .resume:
                return "CMPedometerEventType.resume"

            @unknown default:
                return "CMPedometerEventType.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
