#if canImport(GameKit) && compiler(<5.7.1)
    import GameKit

    @available(watchOS, unavailable)
    extension GKTurnBasedParticipant.Status: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .active:
                return "GKTurnBasedParticipant.Status.active"

            case .declined:
                return "GKTurnBasedParticipant.Status.declined"

            case .done:
                return "GKTurnBasedParticipant.Status.done"

            case .invited:
                return "GKTurnBasedParticipant.Status.invited"

            case .matching:
                return "GKTurnBasedParticipant.Status.matching"

            case .unknown:
                return "GKTurnBasedParticipant.Status.unknown"

            @unknown default:
                return "GKTurnBasedParticipant.Status.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
