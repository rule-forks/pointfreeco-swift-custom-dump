#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(iOS 11.0, macCatalyst 13.1, tvOS 11.0, *)
        @available(watchOS, unavailable)
        extension UISplitViewController.PrimaryEdge: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .leading:
                    return "UISplitViewController.PrimaryEdge.leading"

                case .trailing:
                    return "UISplitViewController.PrimaryEdge.trailing"

                @unknown default:
                    return "UISplitViewController.PrimaryEdge.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
