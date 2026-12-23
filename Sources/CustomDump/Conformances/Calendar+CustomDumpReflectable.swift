public import Foundation

extension Calendar: CustomDumpReflectable {
    public var customDumpMirror: Mirror {
        .init(
            self,
            children: [
                "identifier": self.identifier,
                "locale": self.locale as Any,
                "timeZone": self.timeZone,
                "firstWeekday": self.firstWeekday,
                "minimumDaysInFirstWeek": self.minimumDaysInFirstWeek,
            ],
            displayStyle: .struct
        )
    }
}
