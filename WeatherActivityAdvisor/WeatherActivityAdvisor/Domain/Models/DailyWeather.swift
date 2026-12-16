//
//  DailyWeather.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//


import Foundation

struct DailyWeather: Identifiable, Equatable {
    let id: String
    let date: Date
    let maxTemperature: Double
    let minTemperature: Double
    let precipitation: Double
    let precipitationProbability: Double
    let snowfall: Double
    let windSpeed: Double
    let weatherCode: Int
}
