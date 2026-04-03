import Foundation
import SwiftData

@Model
final class SleepSession {
    var id: UUID
    var startDate: Date
    var plannedWakeDate: Date
    var actualWakeDate: Date?
    var alarmDismissedAt: Date?
    var isArmed: Bool
    var isCompleted: Bool
    var disruptionCount: Int
    var notes: String?
    var createdAt: Date

    @Relationship(deleteRule: .cascade)
    var disruptions: [DisruptionEvent]

    init(
        id: UUID = UUID(),
        startDate: Date,
        plannedWakeDate: Date,
        actualWakeDate: Date? = nil,
        alarmDismissedAt: Date? = nil,
        isArmed: Bool = true,
        isCompleted: Bool = false,
        disruptionCount: Int = 0,
        notes: String? = nil,
        createdAt: Date = .now,
        disruptions: [DisruptionEvent] = []
    ) {
        self.id = id
        self.startDate = startDate
        self.plannedWakeDate = plannedWakeDate
        self.actualWakeDate = actualWakeDate
        self.alarmDismissedAt = alarmDismissedAt
        self.isArmed = isArmed
        self.isCompleted = isCompleted
        self.disruptionCount = disruptionCount
        self.notes = notes
        self.createdAt = createdAt
        self.disruptions = disruptions
    }
}
