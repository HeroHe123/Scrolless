import SwiftUI
import SwiftData

struct RootView: View {
    @Query private var schedules: [SleepSchedule]
    @State private var hasRequestedPermissions = false

    var body: some View {
        Group {
            if schedules.isEmpty {
                OnboardingView()
            } else {
                DashboardView()
            }
        }
        .task {
            guard !hasRequestedPermissions else { return }
            hasRequestedPermissions = true
            await PermissionBootstrapper.bootstrap()
        }
    }
}
