import Foundation
import SwiftData

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published var currentSession: SleepSession?
    @Published var isAlarmArmed = false
    @Published var lastError: String?

    func armTonight(bedtime: Date, wakeDate: Date, context: ModelContext) async {
        do {
            let session = try SleepSessionService.shared.armSession(
                startDate: bedtime,
                wakeDate: wakeDate,
                context: context
            )
            try await AlarmService.shared.scheduleAlarm(for: wakeDate)
            await ScreenTimeService.shared.beginMonitoringSleepWindow(start: bedtime, end: wakeDate)
            currentSession = session
            isAlarmArmed = true
            lastError = nil
        } catch {
            lastError = error.localizedDescription
        }
    }

    func endSession(context: ModelContext) async {
        guard let currentSession else { return }
        do {
            try SleepSessionService.shared.completeSession(currentSession, at: .now, context: context)
            AlarmService.shared.cancelAlarm()
            ScreenTimeService.shared.stopMonitoring()
            isAlarmArmed = false
            lastError = nil
        } catch {
            lastError = error.localizedDescription
        }
    }
}
