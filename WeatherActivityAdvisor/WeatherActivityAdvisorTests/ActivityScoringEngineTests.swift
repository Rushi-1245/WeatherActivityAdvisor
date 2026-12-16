//
//  ActivityScoringEngineTests.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import XCTest
@testable import WeatherActivityAdvisor

final class ActivityScoringEngineTests: XCTestCase {

    private let engine = ActivityScoringEngine()

    func testEmptyWeatherReturnsNoRecommendations() {
        let result = engine.generateRecommendations(from: [])

        XCTAssertTrue(result.isEmpty)
    }

    func testGeneratesAllFourActivities() {
        let weather = [makeWeather(
            snowfall: 8,
            maxTemperature: 22,
            precipitationProbability: 10,
            windSpeed: 15
        )]

        let result = engine.generateRecommendations(from: weather)

        XCTAssertEqual(result.count, 4)
    }

    func testRecommendationsAreSortedByScoreDescending() {
        let weather = [
            makeWeather(
                snowfall: 5,
                maxTemperature: 22,
                precipitationProbability: 20,
                windSpeed: 15
            ),
            makeWeather(
                snowfall: 0,
                maxTemperature: 24,
                precipitationProbability: 80,
                windSpeed: 10
            )
        ]

        let result = engine.generateRecommendations(from: weather)

        let scores = result.map(\.score)

        XCTAssertEqual(scores, scores.sorted(by: >))
    }

    func testScoresAreWithinValidRange() {
        let weather = [
            makeWeather(
                snowfall: 10,
                maxTemperature: 20,
                precipitationProbability: 50,
                windSpeed: 20
            )
        ]

        let result = engine.generateRecommendations(from: weather)

        for recommendation in result {
            XCTAssertTrue((0...100).contains(recommendation.score))
        }
    }

    private func makeWeather(
        snowfall: Double,
        maxTemperature: Double,
        precipitationProbability: Double,
        windSpeed: Double
    ) -> DailyWeather {
        DailyWeather(
            id: "2026-12-15",
            date: Date(),
            maxTemperature: maxTemperature,
            minTemperature: maxTemperature - 5,
            precipitation: 2,
            precipitationProbability: precipitationProbability,
            snowfall: snowfall,
            windSpeed: windSpeed,
            weatherCode: 1
        )
    }
}
