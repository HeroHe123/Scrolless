import SwiftUI
import SwiftData

struct OnboardingView: View {
    @Environment(\.modelContext) private var modelContext

    @State private var bedtime = Calendar.current.date(bySettingHour: 23, minute: 0, second: 0, of: .now) ?? .now
    @State private var wakeTime = Calendar.current.date(bySettingHour: 7, minute: 0, second: 0, of: .now) ?? .now
    @State private var accountabilityEnabled = true

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Scrolless")
                            .font(.largeTitle.bold())
                        Text("An accountability alarm clock for people who keep trading sleep for scrolling.")
                            .foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Label("Tracks only during your armed sleep window", systemImage: "moon.zzz.fill")
                        Label("Focused on accountability, not all-day surveillance", systemImage: "lock.shield.fill")
                        Label("Designed for friend-based sleep accountability", systemImage: "person.2.fill")
                    }
                    .font(.subheadline)

                    VStack(spacing: 16) {
                        DatePicker("Bedtime", selection: $bedtime, displayedComponents: .hourAndMinute)
                        DatePicker("Wake time", selection: $wakeTime, displayedComponents: .hourAndMinute)
                        Toggle("Enable accountability mode", isOn: $accountabilityEnabled)
                    }

                    Button("Create My Sleep Plan") {
                        let calendar = Calendar.current
                        let bedtimeComponents = calendar.dateComponents([.hour, .minute], from: bedtime)
                        let wakeComponents = calendar.dateComponents([.hour, .minute], from: wakeTime)

                        let schedule = SleepSchedule(
                            bedtimeHour: bedtimeComponents.hour ?? 23,
                            bedtimeMinute: bedtimeComponents.minute ?? 0,
                            wakeHour: wakeComponents.hour ?? 7,
                            wakeMinute: wakeComponents.minute ?? 0,
                            alarmEnabled: true,
                            accountabilityEnabled: accountabilityEnabled
                        )

                        modelContext.insert(schedule)
                        try? modelContext.save()
                    }
                    .buttonStyle(.borderedProminent)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
            }
        }
    }
}
