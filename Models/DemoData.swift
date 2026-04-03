import Foundation

enum DemoData {
    static let contract = DemoContract(
        bedtime: "11:30 PM",
        wakeTime: "7:00 AM",
        nightlyPenalty: 5,
        streak: 6,
        monthlyLoss: 15,
        sleepScore: 88
    )

    static let insights: [DemoInsight] = [
        DemoInsight(title: "Average Sleep", value: "7h 24m", subtitle: "Last 14 nights", systemImage: "bed.double.fill"),
        DemoInsight(title: "Consistency", value: "91%", subtitle: "Bedtime stability", systemImage: "waveform.path.ecg"),
        DemoInsight(title: "Protected Nights", value: "12", subtitle: "This month", systemImage: "shield.lefthalf.filled"),
        DemoInsight(title: "Violations", value: "3", subtitle: "This month", systemImage: "exclamationmark.triangle.fill")
    ]

    static let leaderboard: [DemoFriend] = [
        DemoFriend(name: "Noah", streak: 18, monthlyPenalty: 0, rank: 1, status: "Locked in"),
        DemoFriend(name: "Hero", streak: 6, monthlyPenalty: 15, rank: 2, status: "Recovering"),
        DemoFriend(name: "Maya", streak: 5, monthlyPenalty: 10, rank: 3, status: "Close behind"),
        DemoFriend(name: "Ethan", streak: 2, monthlyPenalty: 25, rank: 4, status: "Needs discipline")
    ]

    static let sleepNights: [DemoSleepNight] = {
        let calendar = Calendar.current
        let today = Date()
        return (0..<28).map { offset in
            let date = calendar.date(byAdding: .day, value: -offset, to: today) ?? today
            let violated = [2, 7, 13, 19].contains(offset)
            return DemoSleepNight(
                date: date,
                score: violated ? Int.random(in: 55...72) : Int.random(in: 82...97),
                violated: violated,
                penalty: violated ? [5, 10].randomElement() ?? 5 : 0
            )
        }
        .reversed()
    }()
}
