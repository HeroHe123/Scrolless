import SwiftUI

struct InsightsView: View {
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    SectionHeader(title: "Insights", subtitle: "A polished demo of sleep analysis and trend tracking.")

                    ForEach(DemoData.insights) { insight in
                        GlassCard {
                            HStack(spacing: 14) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.white.opacity(0.06))
                                        .frame(width: 52, height: 52)
                                    Image(systemName: insight.systemImage)
                                        .foregroundStyle(ScrollessTheme.accent)
                                }

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(insight.title)
                                        .foregroundStyle(ScrollessTheme.textSecondary)
                                        .font(.caption)
                                    Text(insight.value)
                                        .foregroundStyle(ScrollessTheme.textPrimary)
                                        .font(.title3.weight(.bold))
                                    Text(insight.subtitle)
                                        .foregroundStyle(ScrollessTheme.textSecondary)
                                        .font(.caption)
                                }

                                Spacer()
                            }
                        }
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Weekly Trend")
                                .font(.headline)
                                .foregroundStyle(ScrollessTheme.textPrimary)

                            HStack(alignment: .bottom, spacing: 10) {
                                ForEach([72, 84, 78, 91, 88, 94, 86], id: \.self) { value in
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(LinearGradient(colors: [ScrollessTheme.accentSoft, ScrollessTheme.accent], startPoint: .top, endPoint: .bottom))
                                        .frame(width: 28, height: CGFloat(value) * 1.2)
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.top, 8)
                        }
                    }
                }
                .padding(20)
            }
            .scrollessBackground()
            .navigationTitle("Insights")
        }
    }
}
