import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            SleepCalendarView()
                .tabItem {
                    Label("Calendar", systemImage: "calendar")
                }

            FriendsView()
                .tabItem {
                    Label("Friends", systemImage: "person.3.fill")
                }

            InsightsView()
                .tabItem {
                    Label("Insights", systemImage: "chart.xyaxis.line")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        .tint(ScrollessTheme.accent)
    }
}
