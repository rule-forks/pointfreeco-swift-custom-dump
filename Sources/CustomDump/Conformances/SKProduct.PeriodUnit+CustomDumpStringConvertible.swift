#if canImport(StoreKit)
    public import StoreKit

    @available(iOS 11.2, macCatalyst 13, macOS 10.13.2, tvOS 11.2, watchOS 6.2, *)
    @diagnose(DeprecatedDeclaration, as: ignored, reason: "Apple deprecates it; the upstream still conforms it")
    extension SKProduct.PeriodUnit: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .day:
                return "SKProduct.PeriodUnit.day"

            case .week:
                return "SKProduct.PeriodUnit.week"

            case .month:
                return "SKProduct.PeriodUnit.month"

            case .year:
                return "SKProduct.PeriodUnit.year"

            @unknown default:
                return "SKProduct.PeriodUnit.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
