#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(iOS 14.0, macCatalyst 14.0, tvOS 14.0, *)
        @available(watchOS, unavailable)
        extension UISplitViewController.Column: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .primary:
                    return "UISplitViewController.Column.primary"

                case .supplementary:
                    return "UISplitViewController.Column.supplementary"

                case .secondary:
                    return "UISplitViewController.Column.secondary"

                case .compact:
                    return "UISplitViewController.Column.compact"

                #if compiler(>=6.2)
                    case .inspector:
                        return "UISplitViewController.Column.inspector"
                #endif

                @unknown default:
                    return "UISplitViewController.Column.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
