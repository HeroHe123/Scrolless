import SwiftUI

struct DashboardView: View {
    @State private var isArmed = true
    @State private var pulse = false

    private let contract = DemoData.contract

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    contractCard
                    metricsRow
                    leaderboardPreview
                    analysisPreview
                }
                .padding(20)
            }
            .navigationBarTitleDisplayMode(.inline)
            .scrollessBackground()
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                pulse.toggle()
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Scrolless")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(ScrollessTheme.textPrimary)
            Text("A sleep accountability contract that makes nighttime scrolling expensive.")
                .foregroundStyle(ScrollessTheme.textSecondary)
        }
    }

    private var contractCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 18) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Tonight's Contract")
                            .font(.headline)
                            .foregroundStyle(ScrollessTheme.textSecondary)
                        Text("\(contract.bedtime)  •  \(contract.wakeTime)")
                            .font(.title2.weight(.bold))
                            .foregroundStyle(ScrollessTheme.textPrimary)
                    }
                    Spacer()
                    ZStack {
                        Circle()
                            .fill((isArmed ? ScrollessTheme.accent : Color.gray).opacity(pulse ? 0.28 : 0.14))
                            .frame(width: 58, height: 58)
                        Image(systemName: isArmed ? "shield.fill" : "shield.slash.fill")
                            .font(.title3)
                            .foregroundStyle(isArmed ? ScrollessTheme.accent : ScrollessTheme.textSecondary)
                    }
                }

                HStack(spacing: 12) {
                    MetricPill(title: "Penalty", value: "$\(contract.nightlyPenalty)")
                    MetricPill(title: "Streak", value: "\(contract.streak) days")
                    MetricPill(title: "Score", value: "\(contract.sleepScore)")
                }

                Button {
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.88)) {
                        isArmed.toggle()
                    }
                } label: {
                    HStack {
                        Image(systemName: isArmed ? "moon.stars.fill" : "alarm.fill")
                        Text(isArmed ? "Sleep Protection Armed" : "Arm Tonight's Alarm")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(isArmed ? ScrollessTheme.accent : ScrollessTheme.warning)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                }

                NavigationLink {
                    ActiveSleepSessionView()
                } label: {
                    HStack {
                        Image(systemName: "waveform.badge.magnifyingglass")
                        Text("Open Active Sleep Mode")
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                    .foregroundStyle(ScrollessTheme.textPrimary)
                }
            }
        }
    }

    private var metricsRow: some View {
        HStack(spacing: 16) {
            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: "dollarsign.circle.fill")
                        .foregroundStyle(ScrollessTheme.warning)
                    Text("This Month")
                        .foregroundStyle(ScrollessTheme.textSecondary)
                    Text("$\(contract.monthlyLoss)")
                        .font(.title.weight(.bold))
                        .foregroundStyle(ScrollessTheme.textPrimary)
                }
            }

            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: "bed.double.fill")
                        .foregroundStyle(ScrollessTheme.success)
                    Text("Protected Nights")
                        .foregroundStyle(ScrollessTheme.textSecondary)
                    Text("12")
                        .font(.title.weight(.bold))
                        .foregroundStyle(ScrollessTheme.textPrimary)
                }
            }
        }
    }

    private var leaderboardPreview: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                SectionHeader(title: "Accountability Circle", subtitle: "Your group sees whether you held the line.")
                ForEach(DemoData.leaderboard.prefix(3)) { friend in
                    FriendRow(friend: friend)
                }
            }
        }
    }

    private var analysisPreview: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                SectionHeader(title: "Sleep Analysis", subtitle: "Clean, simple, and presentation-ready.")
                ForEach(DemoData.insights.prefix(2)) { insight in
                    HStack {
                        Image(systemName: insight.systemImage)
                            .frame(width: 34)
                            .foregroundStyle(ScrollessTheme.accent)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(insight.title)
                                .foregroundStyle(ScrollessTheme.textSecondary)
                                .font(.caption)
                            Text(insight.value)
                                .foregroundStyle(ScrollessTheme.textPrimary)
                                .font(.headline)
                        }
                        Spacer()
                        Text(insight.subtitle)
                            .foregroundStyle(ScrollessTheme.textSecondary)
                            .font(.caption)
                    }
                }
            }
        }
    }
}
