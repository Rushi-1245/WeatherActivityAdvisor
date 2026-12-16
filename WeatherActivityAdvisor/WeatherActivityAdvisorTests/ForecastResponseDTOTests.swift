//
//  ForecastResponseDTOTests.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import XCTest
@testable import WeatherActivityAdvisor

final class ForecastResponseDTOTests: XCTestCase {

    func testForecastResponseDecodesAndMapsToDomain() throws {
        let json = """
        {
            "daily": {
                "time": ["2026-12-15"],
                "temperature_2m_max": [25.0],
                "temperature_2m_min": [18.0],
                "precipitation_sum": [2.0],
                "precipitation_probability_max": [20],
                "snowfall_sum": [0.0],
                "wind_speed_10m_max": [12.0],
                "weather_code": [1]
            }
        }
        """

        let data = Data(json.utf8)

        let response = try JSONDecoder().decode(
            ForecastResponseDTO.self,
            from: data
        )

        let weather = try response.daily.toDomain()

        XCTAssertEqual(weather.count, 1)
        XCTAssertEqual(weather[0].maxTemperature, 25)
        XCTAssertEqual(weather[0].minTemperature, 18)
        XCTAssertEqual(weather[0].precipitationProbability, 20)
        XCTAssertEqual(weather[0].weatherCode, 1)
    }

    func testMismatchedForecastArraysThrowError() throws {
        let dto = DailyWeatherDTO(
            time: ["2026-12-15"],
            temperatureMax: [],
            temperatureMin: [18],
            precipitation: [0],
            precipitationProbability: [10],
            snowfall: [0],
            windSpeed: [10],
            weatherCode: [1]
        )

        XCTAssertThrowsError(try dto.toDomain())
    }
}
