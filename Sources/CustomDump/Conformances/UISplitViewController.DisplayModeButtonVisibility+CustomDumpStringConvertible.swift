#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(iOS 14.5, macCatalyst 14.5, tvOS 14.5, *)
        @available(watchOS, unavailable)
        extension UISplitViewController.DisplayModeButtonVisibility: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .automatic:
                    return "UISplitViewController.DisplayModeButtonVisibility.automatic"

                case .never:
                    return "UISplitViewController.DisplayModeButtonVisibility.never"

                case .always:
                    return "UISplitViewController.DisplayModeButtonVisibility.always"

                @unknown default:
                    return
                        "UISplitViewController.DisplayModeButtonVisibility.(@unknown default, rawValue: \(self.rawValue))"
                }
            }

        }
    #endif
#endif
