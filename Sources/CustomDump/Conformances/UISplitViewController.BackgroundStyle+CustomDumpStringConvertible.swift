#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(iOS 13.0, macCatalyst 13.1, *)
        @available(tvOS, unavailable)
        @available(watchOS, unavailable)
        extension UISplitViewController.BackgroundStyle: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .none:
                    return "UISplitViewController.BackgroundStyle.none"

                case .sidebar:
                    return "UISplitViewController.BackgroundStyle.sidebar"

                @unknown default:
                    return
                        "UISplitViewController.BackgroundStyle.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
