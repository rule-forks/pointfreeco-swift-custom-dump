public protocol CustomDumpReflectable {
    var customDumpMirror: Mirror { get }
}

extension Mirror {
    init(customDumpReflecting subject: Any) {
        self = (subject as? any CustomDumpReflectable)?.customDumpMirror ?? Mirror(reflecting: subject)
    }
}
