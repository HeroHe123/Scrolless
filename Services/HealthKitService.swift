import Foundation

final class HealthKitService {
    static let shared = HealthKitService()

    private init() {}

    func requestAccess() async {
        // TODO: Wire up HealthKit sleep permissions and queries.
        print("HealthKit access scaffolded.")
    }
}
