import SwiftUI

struct MorningSummaryView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Morning Result")
                        .font(.largeTitle.bold())
                        .foregroundStyle(ScrollessTheme.textPrimary)
                    Text("A clear summary of whether the contract held through the night.")
                        .foregroundStyle(ScrollessTheme.textSecondary)
                }

                GlassCard {
                    VStack(alignment: .leading, spacing: 14) {
                        Label("Protected Night", systemImage: "checkmark.shield.fill")
                            .foregroundStyle(ScrollessTheme.success)
                            .font(.headline)
                        Text("No penalty applied. Your phone stayed quiet during the protected window.")
                            .foregroundStyle(ScrollessTheme.textSecondary)
                        HStack(spacing: 12) {
                            MetricPill(title: "Score", value: "91")
                            MetricPill(title: "Penalty", value: "$0")
                            MetricPill(title: "Streak", value: "7 days")
                        }
                    }
                }

                GlassCard {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Session Details")
                            .font(.headline)
                            .foregroundStyle(ScrollessTheme.textPrimary)
                        summaryRow("Bedtime", value: "11:30 PM")
                        summaryRow("Wake Time", value: "7:00 AM")
                        summaryRow("Disruptions", value: "0")
                        summaryRow("Shared with Group", value: "Enabled")
                    }
                }
            }
            .padding(20)
        }
        .scrollessBackground()
    }

    @ViewBuilder
    private func summaryRow(_ title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(ScrollessTheme.textSecondary)
            Spacer()
            Text(value)
                .foregroundStyle(ScrollessTheme.textPrimary)
                .fontWeight(.semibold)
        }
    }
}
