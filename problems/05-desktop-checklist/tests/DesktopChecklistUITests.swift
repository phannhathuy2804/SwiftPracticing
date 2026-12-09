import XCTest

final class DesktopChecklistUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testAddRejectsWhitespaceAndTrimsValidTitle() {
        let app = launchChecklist()
        let input = app.textFields["taskInput"]
        let addButton = app.buttons["addTask"]
        let remainingCount = app.staticTexts["remainingCount"]

        XCTAssertEqual(remainingCount.value as? String, "2 tasks remaining")
        XCTAssertFalse(addButton.isEnabled)

        input.click()
        input.typeText(" ")
        XCTAssertFalse(addButton.isEnabled)

        input.typeText("Run smoke tests ")
        XCTAssertTrue(addButton.isEnabled)
        addButton.click()

        let newTask = app.checkBoxes["task-3"]
        XCTAssertTrue(newTask.waitForExistence(timeout: 3))
        XCTAssertEqual(newTask.label, "Run smoke tests")
        XCTAssertEqual(newTask.value as? Int, 0)
        XCTAssertEqual(input.value as? String, "")
        XCTAssertFalse(addButton.isEnabled)
        XCTAssertEqual(remainingCount.value as? String, "3 tasks remaining")
    }

    @MainActor
    func testCompletingAndReopeningATaskUpdatesTheFilterAndCount() {
        let app = launchChecklist()
        let task = app.checkBoxes["task-1"]
        let otherTask = app.checkBoxes["task-2"]
        let showCompleted = app.checkBoxes["showCompleted"]
        let remainingCount = app.staticTexts["remainingCount"]

        XCTAssertEqual(task.label, "Review build")
        XCTAssertEqual(otherTask.label, "Share notes")
        XCTAssertEqual(showCompleted.value as? Int, 0)
        task.click()

        XCTAssertTrue(task.waitForNonExistence(timeout: 3))
        XCTAssertTrue(otherTask.exists)
        XCTAssertEqual(remainingCount.value as? String, "1 task remaining")

        showCompleted.click()
        XCTAssertTrue(task.waitForExistence(timeout: 3))
        XCTAssertEqual(task.value as? Int, 1)
        XCTAssertEqual(remainingCount.value as? String, "1 task remaining")

        task.click()
        XCTAssertEqual(task.value as? Int, 0)
        XCTAssertEqual(remainingCount.value as? String, "2 tasks remaining")

        showCompleted.click()
        XCTAssertTrue(task.exists)
        XCTAssertTrue(otherTask.exists)
    }

    @MainActor
    func testEmptyStateOnlyAppearsWhenCompletedTasksAreHidden() {
        let app = launchChecklist()
        let emptyState = app.staticTexts["emptyState"]
        let remainingCount = app.staticTexts["remainingCount"]
        let showCompleted = app.checkBoxes["showCompleted"]

        XCTAssertFalse(emptyState.exists)
        app.checkBoxes["task-1"].click()
        XCTAssertFalse(emptyState.exists)
        app.checkBoxes["task-2"].click()

        XCTAssertTrue(emptyState.waitForExistence(timeout: 3))
        XCTAssertEqual(emptyState.value as? String, "No open tasks")
        XCTAssertEqual(remainingCount.value as? String, "0 tasks remaining")

        showCompleted.click()
        XCTAssertTrue(emptyState.waitForNonExistence(timeout: 3))
        XCTAssertEqual(app.checkBoxes["task-1"].value as? Int, 1)
        XCTAssertEqual(app.checkBoxes["task-2"].value as? Int, 1)
        XCTAssertEqual(remainingCount.value as? String, "0 tasks remaining")

        showCompleted.click()
        XCTAssertTrue(emptyState.waitForExistence(timeout: 3))
    }

    @MainActor
    func testTasksWithTheSameTitleCanBeCompletedIndependently() {
        let app = launchChecklist()
        let input = app.textFields["taskInput"]
        let original = app.checkBoxes["task-1"]
        let duplicate = app.checkBoxes["task-3"]

        input.click()
        input.typeText("Review build")
        app.buttons["addTask"].click()
        XCTAssertTrue(duplicate.waitForExistence(timeout: 3))
        XCTAssertEqual(duplicate.label, original.label)

        duplicate.click()

        XCTAssertTrue(duplicate.waitForNonExistence(timeout: 3))
        XCTAssertEqual(original.value as? Int, 0)
        XCTAssertEqual(app.staticTexts["remainingCount"].value as? String, "2 tasks remaining")
    }

    @MainActor
    private func launchChecklist() -> XCUIApplication {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.textFields["taskInput"].waitForExistence(timeout: 5))
        return app
    }
}
