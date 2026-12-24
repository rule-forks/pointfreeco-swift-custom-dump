#if canImport(StoreKit)
    public import StoreKit

    @diagnose(DeprecatedDeclaration, as: ignored, reason: "Apple deprecates it; the upstream still conforms it")
    extension SKPaymentTransactionState: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .purchasing:
                return "SKPaymentTransactionState.purchasing"

            case .purchased:
                return "SKPaymentTransactionState.purchased"

            case .failed:
                return "SKPaymentTransactionState.failed"

            case .restored:
                return "SKPaymentTransactionState.restored"

            case .deferred:
                return "SKPaymentTransactionState.deferred"

            @unknown default:
                return "SKPaymentTransactionState.(@unknown default, rawValue: \(self.rawValue))"
            }
        }
    }
#endif
