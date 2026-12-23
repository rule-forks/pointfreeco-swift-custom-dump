import Foundation

public protocol _CustomDiffObject {
    var _customDiffValues: (Any, Any) { get }
    var _customDiffType: Any.Type? { get }
    var _objectIdentifier: ObjectIdentifier { get }
}

extension _CustomDiffObject {
    public var _customDiffType: Any.Type? { nil }
}

extension _CustomDiffObject where Self: AnyObject {
    public var _objectIdentifier: ObjectIdentifier {
        ObjectIdentifier(self)
    }
}
