import SwiftUI

struct MorningSummaryView: View {
    let session: SleepSession

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Morning Summary")
                .font(.largeTitle.bold())

            summaryRow("Planned wake", value: session.plannedWakeDate.formatted(date: .abbreviated, time: .shortened))
            summaryRow("Actual wake", value: session.actualWakeDate?.formatted(date: .abbreviated, time: .shortened) ?? "Not ended yet")
            summaryRow("Disruptions", value: "\(session.disruptionCount)")
            summaryRow("Status", value: session.disruptionCount == 0 ? "Protected" : "Sleep window was broken")

            Spacer()
        }
        .padding()
        .navigationTitle("Summary")
    }

    @ViewBuilder
    private func summaryRow(_ title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline)
        }
    }
}
