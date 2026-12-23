#if canImport(CoreImage)
    public import CoreImage

    extension CIRenderDestinationAlphaMode: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .none:
                return "CIRenderDestinationAlphaMode.none"

            case .premultiplied:
                return "CIRenderDestinationAlphaMode.premultiplied"

            case .unpremultiplied:
                return "CIRenderDestinationAlphaMode.unpremultiplied"

            @unknown default:
                return "CIRenderDestinationAlphaMode.(@unknown default, rawValue: \(self.rawValue)"
            }
        }
    }
#endif
