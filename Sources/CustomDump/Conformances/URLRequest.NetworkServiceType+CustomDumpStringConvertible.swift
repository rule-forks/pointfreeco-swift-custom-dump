#if FoundationNetworking && canImport(FoundationNetworking)
    public import FoundationNetworking
#endif

#if FoundationNetworking && canImport(FoundationNetworking)
    extension URLRequest.NetworkServiceType: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self { #if canImport(FoundationNetworking)
                case .background:
                    return "URLRequest.NetworkServiceType.background"

                case .default:
                    return "URLRequest.NetworkServiceType.default"

                case .networkServiceTypeCallSignaling:
                    return "URLRequest.NetworkServiceType.networkServiceTypeCallSignaling"

                case .video:
                    return "URLRequest.NetworkServiceType.video"

                case .voice:
                    return "URLRequest.NetworkServiceType.voice"

                case .voip:
                    return "URLRequest.NetworkServiceType.voip"
            #else
                case .avStreaming:
                    return "URLRequest.NetworkServiceType.avStreaming"

                case .background:
                    return "URLRequest.NetworkServiceType.background"

                case .callSignaling:
                    return "URLRequest.NetworkServiceType.callSignaling"

                case .default:
                    return "URLRequest.NetworkServiceType.default"

                case .responsiveAV:
                    return "URLRequest.NetworkServiceType.responsiveAV"

                case .responsiveData:
                    return "URLRequest.NetworkServiceType.responsiveData"

                case .video:
                    return "URLRequest.NetworkServiceType.video"

                case .voice:
                    return "URLRequest.NetworkServiceType.voice"

                case .voip:
                    return "URLRequest.NetworkServiceType.voip"

                @unknown default:
                    return "URLRequest.NetworkServiceType.(@unknown default, rawValue: \(self.rawValue))"
            #endif
            }
        }
    }
#endif
