#if canImport(SwiftUI)
    public import SwiftUI

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    extension Animation: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            switch self {
            case .easeIn:
                return "Animation.easeIn"

            case .easeInOut:
                return "Animation.easeInOut"

            case .easeOut:
                return "Animation.easeOut"

            case .interactiveSpring:
                return "Animation.interactiveSpring()"

            case .linear:
                return "Animation.linear"

            case .spring:
                return "Animation.spring()"

            default:
                var tracker = ObjectTracker()
                let base = _customDump(
                    Mirror(reflecting: self).children.first?.value as Any,
                    name: nil,
                    indent: 2,
                    isRoot: false,
                    maxDepth: .max,
                    tracker: &tracker
                )
                return """
                    Animation(
                    \(base)
                    )
                    """
            }
        }
    }
#endif
