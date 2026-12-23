#if canImport(CoreMotion)
    public import CoreMotion

    extension CMMotionActivityConfidence: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .high:
                return "CMMotionActivityConfidence.high"

            case .low:
                return "CMMotionActivityConfidence.low"

            case .medium:
                return "CMMotionActivityConfidence.medium"

            @unknown default:
                return "CMMotionActivityConfidence.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
