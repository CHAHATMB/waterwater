import Foundation
import Combine

class WaterStore: ObservableObject {
    @Published var glassesCount: Int {
        didSet { UserDefaults.standard.set(glassesCount, forKey: "glassesCount") }
    }

    @Published var dailyGoal: Int {
        didSet { UserDefaults.standard.set(dailyGoal, forKey: "dailyGoal") }
    }

    var progress: Double {
        guard dailyGoal > 0 else { return 0 }
        return min(Double(glassesCount) / Double(dailyGoal), 1.0)
    }

    var isGoalReached: Bool { glassesCount >= dailyGoal }

    init() {
        self.glassesCount = UserDefaults.standard.integer(forKey: "glassesCount")
        let savedGoal = UserDefaults.standard.integer(forKey: "dailyGoal")
        self.dailyGoal = savedGoal > 0 ? savedGoal : 8
    }

    func addGlass() {
        glassesCount += 1
    }

    func removeGlass() {
        if glassesCount > 0 { glassesCount -= 1 }
    }

    func resetDay() {
        glassesCount = 0
    }
}
