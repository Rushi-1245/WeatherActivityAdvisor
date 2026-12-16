//
//  WeatherActivityViewModelTests.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import XCTest
@testable import WeatherActivityAdvisor

@MainActor
final class WeatherActivityViewModelTests: XCTestCase {

    func testSearchCitiesUpdatesResults() async {
        let repository = MockWeatherRepository()
        repository.cities = [makeCity()]

        let viewModel = WeatherActivityViewModel(
            repository: repository
        )

        viewModel.searchText = "Pune"
        await viewModel.searchCities()

        XCTAssertEqual(viewModel.cities.count, 1)
        XCTAssertEqual(viewModel.cities.first?.name, "Pune")
    }

    func testSelectingCityLoadsRecommendations() async {
        let repository = MockWeatherRepository()
        repository.weather = [makeWeather()]

        let viewModel = WeatherActivityViewModel(
            repository: repository
        )

        await viewModel.selectCity(makeCity())

        XCTAssertNotNil(viewModel.selectedCity)
        XCTAssertEqual(viewModel.forecast.count, 1)

        if case .loaded(let recommendations) = viewModel.state {
            XCTAssertEqual(recommendations.count, 4)
        } else {
            XCTFail("Expected loaded state")
        }
    }

    func testFailedWeatherRequestUpdatesErrorState() async {
        let repository = MockWeatherRepository()
        repository.shouldFail = true

        let viewModel = WeatherActivityViewModel(
            repository: repository
        )

        await viewModel.selectCity(makeCity())

        if case .error = viewModel.state {
            XCTAssertTrue(true)
        } else {
            XCTFail("Expected error state")
        }
    }

    func testClearSearchResetsViewModel() async {
        let repository = MockWeatherRepository()
        repository.weather = [makeWeather()]

        let viewModel = WeatherActivityViewModel(
            repository: repository
        )

        await viewModel.selectCity(makeCity())
        viewModel.clearSearch()

        XCTAssertNil(viewModel.selectedCity)
        XCTAssertTrue(viewModel.cities.isEmpty)
        XCTAssertEqual(viewModel.searchText, "")

        if case .idle = viewModel.state {
            XCTAssertTrue(true)
        } else {
            XCTFail("Expected idle state")
        }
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
