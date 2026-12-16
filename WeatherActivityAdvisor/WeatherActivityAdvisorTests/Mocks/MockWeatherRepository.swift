//
//  MockWeatherRepository.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation
@testable import WeatherActivityAdvisor

final class MockWeatherRepository: WeatherRepositoryProtocol {

    var cities: [City] = []
    var weather: [DailyWeather] = []
    var shouldFail = false

    func searchCities(query: String) async throws -> [City] {
        if shouldFail {
            throw APIError.requestFailed
        }

        return cities
    }

    func fetchWeather(for city: City) async throws -> [DailyWeather] {
        if shouldFail {
            throw APIError.requestFailed
        }

        return weather
    }
}
