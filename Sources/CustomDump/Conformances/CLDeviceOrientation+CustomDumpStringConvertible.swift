#if canImport(CoreLocation)
    public import CoreLocation

    extension CLDeviceOrientation: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .faceUp:
                return "CLDeviceOrientation.faceUp"

            case .faceDown:
                return "CLDeviceOrientation.faceDown"

            case .landscapeLeft:
                return "CLDeviceOrientation.landscapeLeft"

            case .landscapeRight:
                return "CLDeviceOrientation.landscapeRight"

            case .portrait:
                return "CLDeviceOrientation.portrait"

            case .portraitUpsideDown:
                return "CLDeviceOrientation.portraitUpsideDown"

            case .unknown:
                return "CLDeviceOrientation.unknown"

            @unknown default:
                return "CLDeviceOrientation.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
