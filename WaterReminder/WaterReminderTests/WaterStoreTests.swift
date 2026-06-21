import XCTest
@testable import WaterReminder

final class WaterStoreTests: XCTestCase {
    var store: WaterStore!

    override func setUp() {
        super.setUp()
        UserDefaults.standard.removeObject(forKey: "glassesCount")
        UserDefaults.standard.removeObject(forKey: "dailyGoal")
        store = WaterStore()
    }

    func testInitialState() {
        XCTAssertEqual(store.glassesCount, 0)
        XCTAssertEqual(store.dailyGoal, 8)
    }

    func testAddGlass() {
        store.addGlass()
        XCTAssertEqual(store.glassesCount, 1)
    }

    func testRemoveGlass() {
        store.addGlass()
        store.addGlass()
        store.removeGlass()
        XCTAssertEqual(store.glassesCount, 1)
    }

    func testRemoveGlassDoesNotGoNegative() {
        store.removeGlass()
        XCTAssertEqual(store.glassesCount, 0)
    }

    func testResetDay() {
        store.addGlass()
        store.addGlass()
        store.resetDay()
        XCTAssertEqual(store.glassesCount, 0)
    }

    func testProgress() {
        store.dailyGoal = 4
        store.addGlass()
        store.addGlass()
        XCTAssertEqual(store.progress, 0.5, accuracy: 0.001)
    }

    func testProgressCapsAt1() {
        store.dailyGoal = 2
        store.addGlass()
        store.addGlass()
        store.addGlass()
        XCTAssertEqual(store.progress, 1.0, accuracy: 0.001)
    }

    func testIsGoalReached() {
        store.dailyGoal = 2
        XCTAssertFalse(store.isGoalReached)
        store.addGlass()
        store.addGlass()
        XCTAssertTrue(store.isGoalReached)
    }
}
