#if canImport(UIKit)
    public import UIKit

    #if !os(watchOS)
        @available(watchOS, unavailable)
        extension UIControl.State: CustomDumpReflectable {
            public var customDumpMirror: Mirror {
                struct Option: CustomDumpStringConvertible {
                    var rawValue: UIControl.State

                    var customDumpDescription: String {
                        switch self.rawValue {
                        case .application:
                            return "UIControl.State.application"

                        case .disabled:
                            return "UIControl.State.disabled"

                        case .focused:
                            return "UIControl.State.focused"

                        case .highlighted:
                            return "UIControl.State.highlighted"

                        case .normal:
                            return "UIControl.State.normal"

                        case .reserved:
                            return "UIControl.State.reserved"

                        case .selected:
                            return "UIControl.State.selected"

                        default:
                            return "UIControl.State(rawValue: \(self.rawValue))"
                        }
                    }
                }

                var options = self
                var children: [Option] = []
                let allCases: [UIControl.State] = [
                    .application,
                    .disabled,
                    .focused,
                    .highlighted,
                    .normal,
                    .reserved,
                    .selected,
                ]
                for option in allCases {
                    if options.contains(option) {
                        children.append(.init(rawValue: option))
                        options.subtract(option)
                    }
                }
                if !options.isEmpty {
                    children.append(.init(rawValue: options))
                }

                return .init(
                    self,
                    unlabeledChildren: children,
                    displayStyle: .set
                )
            }
        }
    #endif
#endif
