import SwiftUI

struct ActiveSleepSessionView: View {
    @State private var animateGlow = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            ZStack {
                Circle()
                    .fill(ScrollessTheme.accent.opacity(animateGlow ? 0.30 : 0.14))
                    .frame(width: 220, height: 220)
                    .blur(radius: 8)
                Circle()
                    .stroke(ScrollessTheme.accent.opacity(0.5), lineWidth: 1.5)
                    .frame(width: 180, height: 180)
                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 52))
                    .foregroundStyle(ScrollessTheme.textPrimary)
            }

            VStack(spacing: 10) {
                Text("Sleep Protection Active")
                    .font(.title.bold())
                    .foregroundStyle(ScrollessTheme.textPrimary)
                Text("Protected until 7:00 AM. If nighttime app activity is detected, tonight's contract is broken.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(ScrollessTheme.textSecondary)
                    .padding(.horizontal)
            }

            HStack(spacing: 12) {
                MetricPill(title: "Penalty", value: "$5")
                MetricPill(title: "Wake", value: "7:00 AM")
            }

            Spacer()
        }
        .padding()
        .scrollessBackground()
        .navigationTitle("Sleep Mode")
        .onAppear {
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                animateGlow.toggle()
            }
        }
    }
}
