#if canImport(CoreLocation)
    public import CoreLocation

    @available(iOS 13.4, macOS 10.15.4, tvOS 13.4, watchOS 6.2, *)
    extension CLLocation: CustomDumpReflectable {
        public var customDumpMirror: Mirror {
            var ellipsoidalAltitude: Any? = nil
            var sourceInformation: Any? = nil

            if #available(iOS 15, macOS 12, tvOS 15, watchOS 8, *) {
                ellipsoidalAltitude = self.ellipsoidalAltitude
                sourceInformation = self.sourceInformation
            }

            let children: KeyValuePairs<String, Any?> = [
                "coordinate": coordinate,
                "altitude": altitude,
                "horizontalAccuracy": horizontalAccuracy,
                "verticalAccuracy": verticalAccuracy,
                "course": course,
                "courseAccuracy": courseAccuracy,
                "speed": speed,
                "speedAccuracy": speedAccuracy,
                "timestamp": timestamp,
                "sourceInformation": sourceInformation,
                "ellipsoidalAltitude": ellipsoidalAltitude,
                "floor": floor as Any,
            ]

            return Mirror(
                self,
                children: children.compactMap {
                    guard let value = $1 else { return nil }
                    return ($0, value)
                },
                displayStyle: .class
            )
        }
    }
#endif
