#if canImport(CoreImage)
    public import CoreImage

    extension CIDataMatrixCodeDescriptor.ECCVersion: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {

            case .v000:
                return "CIDataMatrixCodeDescriptor.ECCVersion.v000"

            case .v050:
                return "CIDataMatrixCodeDescriptor.ECCVersion.v050"

            case .v080:
                return "CIDataMatrixCodeDescriptor.ECCVersion.v080"

            case .v100:
                return "CIDataMatrixCodeDescriptor.ECCVersion.v100"

            case .v140:
                return "CIDataMatrixCodeDescriptor.ECCVersion.v140"

            case .v200:
                return "CIDataMatrixCodeDescriptor.ECCVersion.v200"

            @unknown default:
                return
                    "CIDataMatrixCodeDescriptor.ECCVersion.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
