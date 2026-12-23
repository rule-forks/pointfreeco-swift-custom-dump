#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(iOS 8.0, macCatalyst 13.1, *)
        @available(watchOS, unavailable)
        extension UISplitViewController.DisplayMode: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .automatic:
                    return "UISplitViewController.DisplayMode.automatic"

                case .secondaryOnly:
                    return "UISplitViewController.DisplayMode.secondaryOnly"

                case .oneBesideSecondary:
                    return "UISplitViewController.DisplayMode.oneBesideSecondary"

                case .oneOverSecondary:
                    return "UISplitViewController.DisplayMode.oneOverSecondary"

                case .twoBesideSecondary:
                    return "UISplitViewController.DisplayMode.twoBesideSecondary"

                case .twoOverSecondary:
                    return "UISplitViewController.DisplayMode.twoOverSecondary"

                case .twoDisplaceSecondary:
                    return "UISplitViewController.DisplayMode.twoDisplaceSecondary"

                @unknown default:
                    return "UISplitViewController.DisplayMode.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
