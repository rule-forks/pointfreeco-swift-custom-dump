extension UnicodeScalar: CustomDumpRepresentable {
    public var customDumpValue: Any {
        String(self)
    }
}
