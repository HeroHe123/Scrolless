import Foundation

enum PermissionBootstrapper {
    static func bootstrap() async {
        _ = await AlarmService.shared.requestNotificationPermission()
        await ScreenTimeService.shared.requestAuthorization()
        await HealthKitService.shared.requestAccess()
    }
}
