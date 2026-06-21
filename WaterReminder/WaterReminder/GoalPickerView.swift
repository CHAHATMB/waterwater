import SwiftUI

struct GoalPickerView: View {
    @Binding var goal: Int
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            Picker("Daily Goal", selection: $goal) {
                ForEach(4...16, id: \.self) { count in
                    Text("\(count) glasses").tag(count)
                }
            }
            .pickerStyle(.wheel)
            .navigationTitle("Set Daily Goal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
