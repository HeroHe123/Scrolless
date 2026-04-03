import Foundation
import SwiftData

@Model
final class SleepSchedule {
    var bedtimeHour: Int
    var bedtimeMinute: Int
    var wakeHour: Int
    var wakeMinute: Int
    var alarmEnabled: Bool
    var accountabilityEnabled: Bool
    var createdAt: Date

    init(
        bedtimeHour: Int = 23,
        bedtimeMinute: Int = 0,
        wakeHour: Int = 7,
        wakeMinute: Int = 0,
        alarmEnabled: Bool = true,
        accountabilityEnabled: Bool = true,
        createdAt: Date = .now
    ) {
        self.bedtimeHour = bedtimeHour
        self.bedtimeMinute = bedtimeMinute
        self.wakeHour = wakeHour
        self.wakeMinute = wakeMinute
        self.alarmEnabled = alarmEnabled
        self.accountabilityEnabled = accountabilityEnabled
        self.createdAt = createdAt
    }
}
