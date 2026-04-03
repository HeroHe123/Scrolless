import SwiftUI

struct FriendsView: View {
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    SectionHeader(title: "Leaderboard", subtitle: "Friends keep the pressure on when discipline slips.")

                    GlassCard {
                        VStack(spacing: 12) {
                            ForEach(DemoData.leaderboard) { friend in
                                FriendRow(friend: friend)
                            }
                        }
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Group Summary")
                                .font(.headline)
                                .foregroundStyle(ScrollessTheme.textPrimary)
                            Label("Average streak: 7.8 days", systemImage: "flame.fill")
                            Label("Total monthly penalties: $50", systemImage: "dollarsign.circle.fill")
                            Label("Strongest sleeper: Noah", systemImage: "crown.fill")
                        }
                        .foregroundStyle(ScrollessTheme.textSecondary)
                    }
                }
                .padding(20)
            }
            .scrollessBackground()
            .navigationTitle("Friends")
        }
    }
}
