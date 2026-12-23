public import Foundation

extension NSAttributedString: CustomDumpRepresentable {
    public var customDumpValue: Any {
        self.string
    }
}
