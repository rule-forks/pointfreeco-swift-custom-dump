#if canImport(Photos)
    public import Photos

    @available(iOS 14, macCatalyst 14, macOS 11, tvOS 14, *)
    extension PHAccessLevel: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .addOnly:
                return "PHAccessLevel.addOnly"

            case .readWrite:
                return "PHAccessLevel.readWrite"

            @unknown default:
                return "PHAccessLevel.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
