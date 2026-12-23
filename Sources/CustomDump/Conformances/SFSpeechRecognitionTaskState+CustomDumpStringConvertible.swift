#if canImport(Speech)
    public import Speech

    @available(iOS 10, macOS 10.15, *)
    @available(tvOS, unavailable)
    extension SFSpeechRecognitionTaskState: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .canceling:
                return "SFSpeechRecognitionTaskState.canceling"

            case .completed:
                return "SFSpeechRecognitionTaskState.completed"

            case .finishing:
                return "SFSpeechRecognitionTaskState.finishing"

            case .running:
                return "SFSpeechRecognitionTaskState.running"

            case .starting:
                return "SFSpeechRecognitionTaskState.starting"

            @unknown default:
                return "SFSpeechRecognitionTaskState.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
