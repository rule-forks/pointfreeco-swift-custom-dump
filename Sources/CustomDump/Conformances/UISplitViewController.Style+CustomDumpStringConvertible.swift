#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(iOS 14.0, macCatalyst 14.0, tvOS 14.0, *)
        @available(watchOS, unavailable)
        extension UISplitViewController.Style: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .unspecified:
                    return "UISplitViewController.Style.unspecified"

                case .doubleColumn:
                    return "UISplitViewController.Style.doubleColumn"

                case .tripleColumn:
                    return "UISplitViewController.Style.tripleColumn"

                @unknown default:
                    return "UISplitViewController.Style.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
