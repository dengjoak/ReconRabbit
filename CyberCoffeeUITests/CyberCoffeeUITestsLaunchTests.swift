//
//  CyberCoffeeUITestsLaunchTests.swift
//  CyberCoffeeUITests
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import XCTest

final class CyberCoffeeUITestsLaunchTests: XCTestCase {

    override class var runsForEachTargetApplicationUIConfiguration: Bool {
        true
    }

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testLaunch() throws {
        let app = XCUIApplication()
        app.launch()

        // Insert assertions here to verify that your app launches correctly.
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Launch Screen"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
