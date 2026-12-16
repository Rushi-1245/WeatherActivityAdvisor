//
//  WeatherCondition.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 16/12/26.
//


import Foundation

struct WeatherCondition {
    let description: String
    let symbol: String
    let isRain: Bool
    let isSnow: Bool
    let isThunderstorm: Bool

    static func from(code: Int) -> WeatherCondition {
        switch code {
        case 0:
            return WeatherCondition(
                description: "Clear sky",
                symbol: "sun.max.fill",
                isRain: false,
                isSnow: false,
                isThunderstorm: false
            )
        case 1:
            return WeatherCondition(
                description: "Mainly clear",
                symbol: "sun.max.fill",
                isRain: false,
                isSnow: false,
                isThunderstorm: false
            )
        case 2:
            return WeatherCondition(
                description: "Partly cloudy",
                symbol: "cloud.sun.fill",
                isRain: false,
                isSnow: false,
                isThunderstorm: false
            )
        case 3:
            return WeatherCondition(
                description: "Overcast",
                symbol: "cloud.fill",
                isRain: false,
                isSnow: false,
                isThunderstorm: false
            )
        case 45, 48:
            return WeatherCondition(
                description: "Fog",
                symbol: "cloud.fog.fill",
                isRain: false,
                isSnow: false,
                isThunderstorm: false
            )
        case 51...57:
            return WeatherCondition(
                description: "Drizzle",
                symbol: "cloud.drizzle.fill",
                isRain: true,
                isSnow: false,
                isThunderstorm: false
            )
        case 61...67, 80...82:
            return WeatherCondition(
                description: "Rain",
                symbol: "cloud.rain.fill",
                isRain: true,
                isSnow: false,
                isThunderstorm: false
            )
        case 71...77, 85, 86:
            return WeatherCondition(
                description: "Snowfall",
                symbol: "cloud.snow.fill",
                isRain: false,
                isSnow: true,
                isThunderstorm: false
            )
        case 95...99:
            return WeatherCondition(
                description: "Thunderstorm",
                symbol: "cloud.bolt.rain.fill",
                isRain: true,
                isSnow: false,
                isThunderstorm: true
            )
        default:
            return WeatherCondition(
                description: "Unknown",
                symbol: "cloud",
                isRain: false,
                isSnow: false,
                isThunderstorm: false
            )
        }
    }
}
