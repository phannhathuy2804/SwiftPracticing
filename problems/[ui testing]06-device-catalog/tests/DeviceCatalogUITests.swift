import XCTest
import SwiftUI

final class DeviceCatalogUITests: XCTestCase {
    private let devices = [
        ["id": "ipad-air", "name": "iPad Air", "category": "Tablet"],
        ["id": "macbook-air", "name": "MacBook Air", "category": "Laptop"],
        ["id": "mac-mini", "name": "Mac mini", "category": "Desktop"],
        ["id": "studio-display", "name": "Studio Display", "category": "Display"]
    ]

    override func setUpWithError() throws {
        continueAfterFailure = false
    }
    
    @MainActor
    func testTextFiledInput() {
        let app = launchApp()
        let input = app.textFields["catalogSearch"]
        let clearButton = app.buttons["clearSearch"]
        
        XCTAssertTrue(!clearButton.isEnabled)
        
        input.click()
        input.typeText("i")
        XCTAssertTrue(clearButton.isEnabled)
        
        clearButton.click()
        XCTAssertEqual(input.value as? String, "")
        
        input.typeText("ipad")
        let itemButton = app.buttons["device-ipad-air"]
        XCTAssertTrue(itemButton.waitForExistence(timeout: 3))
        XCTAssertEqual(itemButton.label, "iPad Air")
        let resultCount = app.staticTexts["resultCount"]
        XCTAssertEqual(resultCount.value as? String,"1 result")
    }
    
    @MainActor
    func testFilteringItem(){
        let app = launchApp()
        let input = app.textFields["catalogSearch"]
        let clearButton = app.buttons["clearSearch"]

        
        input.click()
        input.typeText("i")
        devices.forEach() { device in
            let itemButton = app.buttons["device-\(device["id"]!)"]
            XCTAssertEqual(itemButton.label, device["name"]!)
        }
        let resultCount = app.staticTexts["resultCount"]
        XCTAssertEqual(resultCount.value as? String, "4 results")
        
        input.click()
        input.typeText(XCUIKeyboardKey.delete.rawValue)
        input.typeText("invali")
        XCTAssertEqual(resultCount.value as? String, "0 results")
        var noResultText = app.staticTexts["noResults"]
        XCTAssertEqual(noResultText.value as? String, "No devices found")
        
        clearButton.click()
        input.typeText(" ")
        XCTAssertEqual(resultCount.value as? String, "4 results")

        clearButton.click()
        devices.forEach() { device in
            let itemButton = app.buttons["device-\(device["id"]!)"]
            XCTAssertEqual(itemButton.label, device["name"]!)
        }
        XCTAssertEqual(resultCount.value as? String, "4 results")
    }
    
    @MainActor
    func testSearchTextProcessing() {
        let app = launchApp()
        let input = app.textFields["catalogSearch"]
        let clearButton = app.buttons["clearSearch"]
        
        input.click()
        input.typeText("AIR")
        for i in 1..<2 {
            let device = devices[i]
            let itemButton = app.buttons["device-\(device["id"]!)"]
            XCTAssertEqual(itemButton.label, device["name"]!)
        }
        let resultCount = app.staticTexts["resultCount"]
        XCTAssertEqual(resultCount.value as? String, "2 results")
    }
    
    
    
    @MainActor
    func testItemDetail() {
        let app = launchApp()
        let input = app.textFields["catalogSearch"]
        
        let noDeviceSelectedText = app.staticTexts["noSelection"]
        XCTAssertEqual(noDeviceSelectedText.value as? String, "Select a device")
        
        devices.forEach() {device  in
            let itemButton = app.buttons["device-\(device["id"]!)"]
            itemButton.click()
            let itemDetailTitle = app.staticTexts["selectedDeviceName"]
            XCTAssertEqual(itemDetailTitle.value as? String, device["name"])
            let itemDetailType = app.staticTexts["selectedDeviceCategory"]
            XCTAssertEqual(itemDetailType.value as? String, device["category"])
        }
    }
    
    @MainActor
    private func launchApp() -> XCUIApplication{
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.textFields["catalogSearch"].waitForExistence(timeout: 5))
        return app
    }
}
