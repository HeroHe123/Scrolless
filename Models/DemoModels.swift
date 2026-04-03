import Foundation

struct DemoFriend: Identifiable {
    let id = UUID()
    let name: String
    let streak: Int
    let monthlyPenalty: Int
    let rank: Int
    let status: String
}

struct DemoSleepNight: Identifiable {
    let id = UUID()
    let date: Date
    let score: Int
    let violated: Bool
    let penalty: Int
}

struct DemoInsight: Identifiable {
    let id = UUID()
    let title: String
    let value: String
    let subtitle: String
    let systemImage: String
}

struct DemoContract {
    let bedtime: String
    let wakeTime: String
    let nightlyPenalty: Int
    let streak: Int
    let monthlyLoss: Int
    let sleepScore: Int
}
