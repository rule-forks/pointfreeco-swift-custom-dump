#if canImport(CoreLocation)
    public import CoreLocation

    extension CLActivityType: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .airborne:
                return "CLActivityType.airborne"

            case .automotiveNavigation:
                return "CLActivityType.automotiveNavigation"

            case .other:
                return "CLActivityType.other"

            case .fitness:
                return "CLActivityType.fitness"

            case .otherNavigation:
                return "CLActivityType.otherNavigation"

            case .maritime:
                return "CLActivityType.maritime"

            @unknown default:
                return "CLActivityType.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
