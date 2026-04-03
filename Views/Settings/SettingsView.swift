import SwiftUI

struct SettingsView: View {
    @State private var bedtime = Date.now
    @State private var wakeTime = Calendar.current.date(byAdding: .hour, value: 8, to: .now) ?? .now
    @State private var penalty = 5.0
    @State private var accountabilityEnabled = true

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    SectionHeader(title: "Settings", subtitle: "Alarm defaults, sleep contract controls, and privacy framing.")

                    GlassCard {
                        VStack(spacing: 16) {
                            DatePicker("Bedtime", selection: $bedtime, displayedComponents: .hourAndMinute)
                            DatePicker("Wake Time", selection: $wakeTime, displayedComponents: .hourAndMinute)
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("Nightly Penalty")
                                    Spacer()
                                    Text("$\(Int(penalty))")
                                }
                                Slider(value: $penalty, in: 1...20, step: 1)
                                    .tint(ScrollessTheme.accent)
                            }
                            Toggle("Enable accountability sharing", isOn: $accountabilityEnabled)
                        }
                        .foregroundStyle(ScrollessTheme.textPrimary)
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 10) {
                            Label("Only active during your sleep window", systemImage: "moon.stars.fill")
                            Label("Designed for accountability, not full-time surveillance", systemImage: "lock.shield.fill")
                            Label("Friends see outcomes, not detailed private app history", systemImage: "person.2.fill")
                        }
                        .foregroundStyle(ScrollessTheme.textSecondary)
                    }
                }
                .padding(20)
            }
            .scrollessBackground()
            .navigationTitle("Settings")
        }
    }
}
