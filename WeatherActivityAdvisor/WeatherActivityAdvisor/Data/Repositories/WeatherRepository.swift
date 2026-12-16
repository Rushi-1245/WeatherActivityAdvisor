//
//  WeatherRepository.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

final class WeatherRepository: WeatherRepositoryProtocol {
    private let geocodingService: GeocodingServiceProtocol
    private let forecastService: ForecastServiceProtocol

    init(
        geocodingService: GeocodingServiceProtocol = GeocodingService(),
        forecastService: ForecastServiceProtocol = ForecastService()
    ) {
        self.geocodingService = geocodingService
        self.forecastService = forecastService
    }

    func searchCities(query: String) async throws -> [City] {
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedQuery.isEmpty else {
            return []
        }

        return try await geocodingService.searchCities(query: trimmedQuery)
    }

    func fetchWeather(for city: City) async throws -> [DailyWeather] {
        try await forecastService.fetchWeather(for: city)
    }
}
