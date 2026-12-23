#if canImport(Speech)
    public import Speech

    @available(iOS 10, macOS 10.15, *)
    @available(tvOS, unavailable)
    extension SFSpeechRecognizerAuthorizationStatus: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .authorized:
                return "SFSpeechRecognizerAuthorizationStatus.authorized"

            case .denied:
                return "SFSpeechRecognizerAuthorizationStatus.denied"

            case .notDetermined:
                return "SFSpeechRecognizerAuthorizationStatus.notDetermined"

            case .restricted:
                return "SFSpeechRecognizerAuthorizationStatus.restricted"

            @unknown default:
                return
                    "SFSpeechRecognizerAuthorizationStatus.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
