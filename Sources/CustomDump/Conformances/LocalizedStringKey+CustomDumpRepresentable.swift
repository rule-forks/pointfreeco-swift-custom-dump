#if canImport(SwiftUI)
    public import SwiftUI

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    extension LocalizedStringKey: CustomDumpRepresentable {
        public var customDumpValue: Any {
            self.formatted()
        }

        private func formatted(
            locale: Locale? = nil,
            tableName: String? = nil,
            bundle: Bundle? = nil,
            comment: StaticString? = nil
        ) -> String {
            let children = Array(Mirror(reflecting: self).children)
            guard let key = children[0].value as? String else { return "" }
            let arguments: [any CVarArg] = Array(Mirror(reflecting: children[2].value).children)
                .compactMap {
                    let children = Array(Mirror(reflecting: $0.value).children)
                    let value: Any
                    let formatter: Formatter?
                    if children[0].label == "storage" {
                        guard
                            let storage = Array(Mirror(reflecting: children[0].value).children)[0].value
                                as? (Any, Formatter?)
                        else { return nil }
                        (value, formatter) = storage
                    } else {
                        value = children[0].value
                        formatter = children[1].value as? Formatter
                    }
                    return formatter?.string(for: value) ?? value as? any CVarArg
                }

            let format = NSLocalizedString(
                key,
                tableName: tableName,
                bundle: bundle ?? .main,
                value: "",
                comment: comment.map(String.init) ?? ""
            )
            return unsafe String(format: format, locale: locale, arguments: arguments)
        }
    }
#endif
