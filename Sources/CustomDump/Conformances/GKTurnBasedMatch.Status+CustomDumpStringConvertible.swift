#if canImport(GameKit) && compiler(<5.7.1)
    import GameKit

    @available(watchOS, unavailable)
    extension GKTurnBasedMatch.Status: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .ended:
                return "GKTurnBasedMatch.Status.ended"

            case .matching:
                return "GKTurnBasedMatch.Status.matching"

            case .open:
                return "GKTurnBasedMatch.Status.open"

            case .unknown:
                return "GKTurnBasedMatch.Status.unknown"

            @unknown default:
                return "GKTurnBasedMatch.Status.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
