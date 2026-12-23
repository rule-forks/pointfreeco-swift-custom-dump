#if canImport(GameKit) && compiler(<5.7.1)
    import GameKit

    @available(watchOS, unavailable)
    extension GKTurnBasedMatch.Outcome: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .customRange:
                return "GKTurnBasedMatch.Outcome.customRange"

            case .first:
                return "GKTurnBasedMatch.Outcome.first"

            case .fourth:
                return "GKTurnBasedMatch.Outcome.fourth"

            case .lost:
                return "GKTurnBasedMatch.Outcome.lost"

            case .none:
                return "GKTurnBasedMatch.Outcome.none"

            case .quit:
                return "GKTurnBasedMatch.Outcome.quit"

            case .second:
                return "GKTurnBasedMatch.Outcome.second"

            case .tied:
                return "GKTurnBasedMatch.Outcome.tied"

            case .timeExpired:
                return "GKTurnBasedMatch.Outcome.timeExpired"

            case .third:
                return "GKTurnBasedMatch.Outcome.third"

            case .won:
                return "GKTurnBasedMatch.Outcome.won"

            @unknown default:
                return "GKTurnBasedMatch.Outcome.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
