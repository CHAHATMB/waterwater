import SwiftUI

struct ContentView: View {
    @StateObject private var store = WaterStore()
    @State private var notificationsEnabled = false
    @State private var showGoalPicker = false

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                progressRing
                counterSection
                actionButtons
                notificationToggle
            }
            .padding()
            .navigationTitle("Water Tracker")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Reset") { store.resetDay() }
                        .foregroundColor(.red)
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Goal: \(store.dailyGoal)") { showGoalPicker = true }
                }
            }
            .sheet(isPresented: $showGoalPicker) {
                GoalPickerView(goal: $store.dailyGoal)
            }
        }
        .onAppear { checkNotificationStatus() }
    }

    private var progressRing: some View {
        ZStack {
            Circle()
                .stroke(Color.blue.opacity(0.2), lineWidth: 20)
                .frame(width: 200, height: 200)

            Circle()
                .trim(from: 0, to: store.progress)
                .stroke(store.isGoalReached ? Color.green : Color.blue, style: StrokeStyle(lineWidth: 20, lineCap: .round))
                .frame(width: 200, height: 200)
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.4), value: store.progress)

            VStack(spacing: 4) {
                Text("\(store.glassesCount)")
                    .font(.system(size: 52, weight: .bold))
                    .foregroundColor(store.isGoalReached ? .green : .primary)
                Text("of \(store.dailyGoal) glasses")
                    .font(.caption)
                    .foregroundColor(.secondary)
                if store.isGoalReached {
                    Text("Goal reached!")
                        .font(.caption2)
                        .foregroundColor(.green)
                }
            }
        }
    }

    private var counterSection: some View {
        HStack(spacing: 40) {
            Button(action: store.removeGlass) {
                Image(systemName: "minus.circle.fill")
                    .font(.system(size: 44))
                    .foregroundColor(store.glassesCount > 0 ? .blue : .gray)
            }
            .disabled(store.glassesCount == 0)

            Image(systemName: "drop.fill")
                .font(.system(size: 44))
                .foregroundColor(.blue)

            Button(action: store.addGlass) {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 44))
                    .foregroundColor(.blue)
            }
        }
    }

    private var actionButtons: some View {
        Button(action: store.addGlass) {
            Label("Drank a glass", systemImage: "drop.fill")
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }

    private var notificationToggle: some View {
        Toggle(isOn: $notificationsEnabled) {
            Label("Hourly Reminders (8am–10pm)", systemImage: "bell.fill")
        }
        .onChange(of: notificationsEnabled) { enabled in
            if enabled {
                NotificationManager.shared.requestPermission { granted in
                    notificationsEnabled = granted
                    if granted { NotificationManager.shared.scheduleHourlyReminders() }
                }
            } else {
                NotificationManager.shared.cancelAll()
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }

    private func checkNotificationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                notificationsEnabled = settings.authorizationStatus == .authorized
            }
        }
    }
}
