#if !os(WASI)
    public import Foundation

    extension Data: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            let bytes = Self.numberFormatter.string(from: self.count as NSNumber) ?? "\(self.count)"
            return "Data(\(bytes) \(self.count == 1 ? "byte" : "bytes"))"
        }

        private static var numberFormatter: NumberFormatter {
            let formatter = NumberFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.numberStyle = .decimal
            formatter.usesGroupingSeparator = true
            return formatter
        }
    }
#endif
