#if canImport(CoreMotion)
    public import CoreMotion

    #if compiler(>=5.4)
        extension CMDeviceMotion.SensorLocation: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .default:
                    return "CMDeviceMotion.SensorLocation.default"

                case .headphoneLeft:
                    return "CMDeviceMotion.SensorLocation.headphoneLeft"

                case .headphoneRight:
                    return "CMDeviceMotion.SensorLocation.headphoneRight"

                @unknown default:
                    return "CMDeviceMotion.SensorLocation.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
