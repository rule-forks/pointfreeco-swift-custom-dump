#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(iOS 14.0, macCatalyst 14.0, tvOS 14.0, *)
        @available(watchOS, unavailable)
        extension UISplitViewController.SplitBehavior: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .automatic:
                    return "UISplitViewController.SplitBehavior.automatic"

                case .tile:
                    return "UISplitViewController.SplitBehavior.tile"

                case .overlay:
                    return "UISplitViewController.SplitBehavior.overlay"

                case .displace:
                    return "UISplitViewController.SplitBehavior.displace"

                @unknown default:
                    return
                        "UISplitViewController.SplitBehavior.(@unknown default, rawValue: \(self.rawValue))"
                }
            }

        }
    #endif
#endif
