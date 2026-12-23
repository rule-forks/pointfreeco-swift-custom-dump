#if canImport(StoreKit)
    public import StoreKit

    @available(*, deprecated)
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
