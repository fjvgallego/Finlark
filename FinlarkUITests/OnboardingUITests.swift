import XCTest

// ONB-001, ONB-002, ONB-004: the onboarding smoke test, on an empty in-memory store (ADR-0007).
final class OnboardingUITests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    @MainActor
    func testOnboardingCreatesAccountAndCategories() {
        let app = XCUIApplication()
        app.launchArguments = ["-inMemoryStore", "-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        app.launch()

        app.buttons["onboarding.getStarted"].tap()

        XCTAssertTrue(app.buttons["onboarding.currency"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["onboarding.currency"].label.contains("USD"))
        app.buttons["onboarding.continue"].tap()

        let startingBalance = app.textFields["onboarding.startingBalance"]
        XCTAssertTrue(startingBalance.waitForExistence(timeout: 5))
        startingBalance.typeText("1250.50")
        app.buttons["onboarding.done"].tap()

        XCTAssertTrue(app.staticTexts["Main account"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["$1,250.50"].exists)
        XCTAssertTrue(app.staticTexts["Groceries"].exists)
    }
}
