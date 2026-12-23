#if canImport(Speech)
    public import Speech

    @available(iOS 10, macOS 10.15, *)
    @available(tvOS, unavailable)
    extension SFSpeechRecognitionTaskHint: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .confirmation:
                return "SFSpeechRecognitionTaskHint.confirmation"

            case .dictation:
                return "SFSpeechRecognitionTaskHint.dictation"

            case .search:
                return "SFSpeechRecognitionTaskHint.search"

            case .unspecified:
                return "SFSpeechRecognitionTaskHint.unspecified"

            @unknown default:
                return "SFSpeechRecognitionTaskHint.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
