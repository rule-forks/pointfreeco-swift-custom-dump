extension Character: CustomDumpRepresentable {
    public var customDumpValue: Any {
        String(self)
    }
}
