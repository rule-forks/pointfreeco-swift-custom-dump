#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(iOS 11, macCatalyst 13, tvOS 11, *)
        @available(watchOS, unavailable)
        extension UIScrollView.ContentInsetAdjustmentBehavior: CustomDumpStringConvertible {
            public var customDumpDescription: String {
                switch self {
                case .always:
                    return "UIScrollView.ContentInsetAdjustmentBehavior.always"

                case .automatic:
                    return "UIScrollView.ContentInsetAdjustmentBehavior.automatic"

                case .never:
                    return "UIScrollView.ContentInsetAdjustmentBehavior.never"

                case .scrollableAxes:
                    return "UIScrollView.ContentInsetAdjustmentBehavior.scrollableAxes"

                @unknown default:
                    return
                        "UIScrollView.ContentInsetAdjustmentBehavior.(@unknown default, rawValue: \(self.rawValue))"
                }
            }
        }
    #endif
#endif
