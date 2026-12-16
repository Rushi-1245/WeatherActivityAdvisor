//
//  WeatherRepositoryProtocol.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//


import Foundation

protocol WeatherRepositoryProtocol {
    func searchCities(query: String) async throws -> [City]

    func fetchWeather(for city: City) async throws -> [DailyWeather]
}
