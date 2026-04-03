import SwiftUI

struct SleepCalendarView: View {
    private let nights = DemoData.sleepNights
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 7)

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    SectionHeader(title: "Sleep Calendar", subtitle: "A month of protected nights, misses, and sleep scores.")

                    GlassCard {
                        LazyVGrid(columns: columns, spacing: 10) {
                            ForEach(nights) { night in
                                VStack(spacing: 6) {
                                    Text(dayNumber(for: night.date))
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(.white)
                                    Circle()
                                        .fill(color(for: night))
                                        .frame(width: 28, height: 28)
                                        .overlay {
                                            Image(systemName: night.violated ? "exclamationmark" : "checkmark")
                                                .font(.caption2.bold())
                                                .foregroundStyle(.white)
                                        }
                                }
                            }
                        }
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Selected Night")
                                .font(.headline)
                                .foregroundStyle(ScrollessTheme.textPrimary)
                            Text("March 31")
                                .foregroundStyle(ScrollessTheme.textSecondary)
                            HStack(spacing: 12) {
                                MetricPill(title: "Score", value: "91")
                                MetricPill(title: "Penalty", value: "$0")
                                MetricPill(title: "Status", value: "Protected")
                            }
                        }
                    }
                }
                .padding(20)
            }
            .scrollessBackground()
            .navigationTitle("Calendar")
        }
    }

    private func color(for night: DemoSleepNight) -> Color {
        night.violated ? ScrollessTheme.warning : ScrollessTheme.success
    }

    private func dayNumber(for date: Date) -> String {
        String(Calendar.current.component(.day, from: date))
    }
}
