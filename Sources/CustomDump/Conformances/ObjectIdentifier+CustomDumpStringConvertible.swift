extension ObjectIdentifier: CustomDumpStringConvertible {
    public var customDumpDescription: String {
        self.debugDescription
            .replacing(/0x0*/, with: "0x")
    }
}
