//
//  ActivityRecommendationTests.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import XCTest
@testable import WeatherActivityAdvisor

final class ActivityRecommendationTests: XCTestCase {

    func testExcellentSuitability() {
        let recommendation = makeRecommendation(score: 85)

        XCTAssertEqual(recommendation.suitability, "Excellent")
    }

    func testGoodSuitability() {
        let recommendation = makeRecommendation(score: 65)

        XCTAssertEqual(recommendation.suitability, "Good")
    }

    func testModerateSuitability() {
        let recommendation = makeRecommendation(score: 45)

        XCTAssertEqual(recommendation.suitability, "Moderate")
    }

    func testPoorSuitability() {
        let recommendation = makeRecommendation(score: 20)

        XCTAssertEqual(recommendation.suitability, "Poor")
    }

    private func makeRecommendation(score: Int) -> ActivityRecommendation {
        ActivityRecommendation(
            activity: .outdoorSightseeing,
            score: score,
            bestDay: Date()
        )
    }
}
