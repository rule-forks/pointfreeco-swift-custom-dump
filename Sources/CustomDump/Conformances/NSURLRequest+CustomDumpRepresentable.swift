#if FoundationNetworking && canImport(FoundationNetworking)
    public import FoundationNetworking

    extension NSURLRequest: CustomDumpRepresentable {
        public var customDumpValue: Any {
            self as URLRequest
        }
    }
#endif
