import Foundation
import Combine

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published var isAlarmArmed = true
    @Published var currentPenalty = 5
    @Published var monthlyLoss = 15
    @Published var streak = 6
}
