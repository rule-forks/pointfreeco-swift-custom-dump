#if canImport(CoreImage)
    public import CoreImage

    @available(watchOS, unavailable)
    extension CIQRCodeDescriptor.ErrorCorrectionLevel: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .levelL:
                return "CIQRCodeDescriptor.ErrorCorrectionLevel.levelL"

            case .levelM:
                return "CIQRCodeDescriptor.ErrorCorrectionLevel.levelM"

            case .levelQ:
                return "CIQRCodeDescriptor.ErrorCorrectionLevel.levelQ"

            case .levelH:
                return "CIQRCodeDescriptor.ErrorCorrectionLevel.levelH"

            @unknown default:
                return
                    "CIQRCodeDescriptor.ErrorCorrectionLevel.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
