#if !os(WASI)
    public import Foundation

    extension Date: CustomDumpStringConvertible {
        public var customDumpDescription: String {
            "Date(\(Self.formatter.string(from: self)))"
        }

        private static var formatter: DateFormatter {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSXXXXX"
            formatter.timeZone = TimeZone.gmt
            return formatter
        }
    }
#endif
