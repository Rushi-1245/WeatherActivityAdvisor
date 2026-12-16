//
//  WeatherRepositoryTests.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import XCTest
@testable import WeatherActivityAdvisor

final class WeatherRepositoryTests: XCTestCase {

    func testSearchCitiesTrimsWhitespace() async throws {
        let service = MockGeocodingService()
        service.cities = [makeCity()]

        let repository = WeatherRepository(
            geocodingService: service,
            forecastService: MockForecastService()
        )

        let result = try await repository.searchCities(query: " Pune ")

        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(service.receivedQuery, "Pune")
    }

    func testEmptySearchDoesNotCallService() async throws {
        let service = MockGeocodingService()

        let repository = WeatherRepository(
            geocodingService: service,
            forecastService: MockForecastService()
        )

        let result = try await repository.searchCities(query: "   ")

        XCTAssertTrue(result.isEmpty)
        XCTAssertNil(service.receivedQuery)
    }

    func testFetchWeatherReturnsForecast() async throws {
        let service = MockForecastService()
        service.weather = [makeWeather()]

        let repository = WeatherRepository(
            geocodingService: MockGeocodingService(),
            forecastService: service
        )

        let result = try await repository.fetchWeather(for: makeCity())

        XCTAssertEqual(result.count, 1)
    }

    private func makeCity() -> City {
        City(
            id: 1,
            name: "Pune",
            country: "India",
            latitude: 18.52,
            longitude: 73.85,
            timezone: "Asia/Kolkata"
        )
    }

    private func makeWeather() -> DailyWeather {
        DailyWeather(
            id: "2026-12-15",
            date: Date(),
            maxTemperature: 25,
            minTemperature: 18,
            precipitation: 0,
            precipitationProbability: 10,
            snowfall: 0,
            windSpeed: 12,
            weatherCode: 1
        )
    }
}

private final class MockGeocodingService: GeocodingServiceProtocol {
    var cities: [City] = []
    var receivedQuery: String?

    func searchCities(query: String) async throws -> [City] {
        receivedQuery = query
        return cities
    }
}

private final class MockForecastService: ForecastServiceProtocol {
    var weather: [DailyWeather] = []

    func fetchWeather(for city: City) async throws -> [DailyWeather] {
        weather
    }
}
