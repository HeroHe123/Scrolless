import Foundation
import SwiftData

@MainActor
final class SleepSessionService {
    static let shared = SleepSessionService()

    private init() {}

    func armSession(startDate: Date, wakeDate: Date, context: ModelContext) throws -> SleepSession {
        let session = SleepSession(startDate: startDate, plannedWakeDate: wakeDate)
        context.insert(session)
        try context.save()
        return session
    }

    func completeSession(_ session: SleepSession, at wakeDate: Date, context: ModelContext) throws {
        session.actualWakeDate = wakeDate
        session.alarmDismissedAt = wakeDate
        session.isArmed = false
        session.isCompleted = true
        try context.save()
    }

    func logDisruption(for session: SleepSession, type: DisruptionType, detail: String? = nil, context: ModelContext) throws {
        let disruption = DisruptionEvent(type: type, detail: detail)
        session.disruptions.append(disruption)
        session.disruptionCount += 1
        try context.save()
    }
}
