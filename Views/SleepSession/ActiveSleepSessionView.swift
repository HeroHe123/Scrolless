import SwiftUI

struct ActiveSleepSessionView: View {
    let endSession: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "moon.stars.fill")
                .font(.system(size: 56))
            Text("Sleep protection is active")
                .font(.title.bold())
            Text("Scrolless is only watching for nighttime app usage because you armed your alarm. No daytime tracking. No creepy nonsense.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Text("Phone down. Future-you has standards.")
                .font(.headline)

            Button("End Sleep Session") {
                endSession()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("Active Session")
    }
}
