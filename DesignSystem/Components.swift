import SwiftUI

struct GlassCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(LinearGradient(
                        colors: [ScrollessTheme.card, ScrollessTheme.cardSecondary],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .overlay(
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .stroke(Color.white.opacity(0.06), lineWidth: 1)
                    )
            )
    }
}

struct MetricPill: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(ScrollessTheme.textSecondary)
            Text(value)
                .font(.headline.weight(.semibold))
                .foregroundStyle(ScrollessTheme.textPrimary)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.05), in: Capsule())
    }
}

struct SectionHeader: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.title2.weight(.bold))
                .foregroundStyle(ScrollessTheme.textPrimary)
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(ScrollessTheme.textSecondary)
        }
    }
}

struct FriendRow: View {
    let friend: DemoFriend

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 44, height: 44)
                Image(systemName: "person.fill")
                    .foregroundStyle(ScrollessTheme.textPrimary)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(friend.name)
                    .foregroundStyle(ScrollessTheme.textPrimary)
                    .font(.headline)
                Text(friend.status)
                    .foregroundStyle(ScrollessTheme.textSecondary)
                    .font(.caption)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text("#\(friend.rank)")
                    .font(.headline)
                    .foregroundStyle(ScrollessTheme.textPrimary)
                Text("\(friend.streak) day streak")
                    .font(.caption)
                    .foregroundStyle(ScrollessTheme.textSecondary)
            }
        }
        .padding(.vertical, 4)
    }
}
