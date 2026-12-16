//
//  WeatherConditionTests.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 16/12/26.
//


import XCTest
@testable import WeatherActivityAdvisor

final class WeatherConditionTests: XCTestCase {

    func testClearSkyCondition() {
        let condition = WeatherCondition.from(code: 0)

        XCTAssertEqual(condition.description, "Clear sky")
        XCTAssertFalse(condition.isRain)
        XCTAssertFalse(condition.isSnow)
        XCTAssertFalse(condition.isThunderstorm)
    }

    func testRainCondition() {
        let condition = WeatherCondition.from(code: 61)

        XCTAssertTrue(condition.isRain)
        XCTAssertFalse(condition.isSnow)
    }

    func testSnowfallCondition() {
        let condition = WeatherCondition.from(code: 71)

        XCTAssertEqual(condition.description, "Snowfall")
        XCTAssertTrue(condition.isSnow)
        XCTAssertFalse(condition.isRain)
        XCTAssertFalse(condition.isThunderstorm)
    }

    func testThunderstormCondition() {
        let condition = WeatherCondition.from(code: 95)

        XCTAssertTrue(condition.isThunderstorm)
        XCTAssertTrue(condition.isRain)
    }
}
