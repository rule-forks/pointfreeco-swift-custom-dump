public import Foundation

extension NSOrderedSet: CustomDumpReflectable {
    public var customDumpMirror: Mirror {
        .init(
            self,
            unlabeledChildren: self.array,
            displayStyle: .collection
        )
    }
}
