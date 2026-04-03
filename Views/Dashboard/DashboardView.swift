import SwiftUI
import SwiftData

struct DashboardView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \SleepSchedule.createdAt) private var schedules: [SleepSchedule]
    @Query(sort: \SleepSession.createdAt, order: .reverse) private var sessions: [SleepSession]
    @StateObject private var viewModel = DashboardViewModel()

    var activeSchedule: SleepSchedule? { schedules.first }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Tonight")
                        .font(.largeTitle.bold())

                    if let schedule = activeSchedule {
                        scheduleCard(for: schedule)
                    }

                    if let session = sessions.first {
                        lastSessionCard(session)
                    }

                    if let error = viewModel.lastError {
                        Text(error)
                            .foregroundStyle(.red)
                            .font(.footnote)
                    }
                }
                .padding()
            }
            .navigationTitle("Scrolless")
        }
    }

    @ViewBuilder
    private func scheduleCard(for schedule: SleepSchedule) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Sleep protection window")
                .font(.headline)

            Text("Bedtime: \(formatTime(hour: schedule.bedtimeHour, minute: schedule.bedtimeMinute))")
            Text("Wake: \(formatTime(hour: schedule.wakeHour, minute: schedule.wakeMinute))")

            Button(viewModel.isAlarmArmed ? "Alarm Armed" : "Arm Tonight’s Alarm") {
                Task {
                    let bedtime = nextDate(hour: schedule.bedtimeHour, minute: schedule.bedtimeMinute, preferTodayIfFuture: true)
                    let wakeDate = nextWakeDate(hour: schedule.wakeHour, minute: schedule.wakeMinute)
                    await viewModel.armTonight(bedtime: bedtime, wakeDate: wakeDate, context: modelContext)
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isAlarmArmed)

            if viewModel.isAlarmArmed {
                NavigationLink {
                    ActiveSleepSessionView(endSession: {
                        Task { await viewModel.endSession(context: modelContext) }
                    })
                } label: {
                    Text("Open Active Session")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    @ViewBuilder
    private func lastSessionCard(_ session: SleepSession) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Last session")
                .font(.headline)
            Text("Disruptions: \(session.disruptionCount)")
            Text("Started: \(session.startDate.formatted(date: .abbreviated, time: .shortened))")
            if let wake = session.actualWakeDate {
                Text("Ended: \(wake.formatted(date: .abbreviated, time: .shortened))")
            }
            NavigationLink {
                MorningSummaryView(session: session)
            } label: {
                Text("View summary")
            }
        }
        .padding()
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private func formatTime(hour: Int, minute: Int) -> String {
        var comps = DateComponents()
        comps.hour = hour
        comps.minute = minute
        let date = Calendar.current.date(from: comps) ?? .now
        return date.formatted(date: .omitted, time: .shortened)
    }

    private func nextDate(hour: Int, minute: Int, preferTodayIfFuture: Bool) -> Date {
        let calendar = Calendar.current
        let now = Date()
        var components = calendar.dateComponents([.year, .month, .day], from: now)
        components.hour = hour
        components.minute = minute
        components.second = 0
        let today = calendar.date(from: components) ?? now

        if preferTodayIfFuture && today > now {
            return today
        }

        return calendar.date(byAdding: .day, value: 1, to: today) ?? today
    }

    private func nextWakeDate(hour: Int, minute: Int) -> Date {
        let calendar = Calendar.current
        let bedtime = nextDate(hour: hour, minute: minute, preferTodayIfFuture: false)
        return bedtime
    }
}
