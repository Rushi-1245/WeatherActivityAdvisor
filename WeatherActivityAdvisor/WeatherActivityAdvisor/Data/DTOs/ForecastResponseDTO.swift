//
//  ForecastResponseDTO.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

struct ForecastResponseDTO: Decodable {
    let daily: DailyWeatherDTO
}

struct DailyWeatherDTO: Decodable {
    let time: [String]
    let temperatureMax: [Double]
    let temperatureMin: [Double]
    let precipitation: [Double]
    let precipitationProbability: [Double?]
    let snowfall: [Double]
    let windSpeed: [Double]
    let weatherCode: [Int]

    enum CodingKeys: String, CodingKey {
        case time
        case temperatureMax = "temperature_2m_max"
        case temperatureMin = "temperature_2m_min"
        case precipitation = "precipitation_sum"
        case precipitationProbability = "precipitation_probability_max"
        case snowfall = "snowfall_sum"
        case windSpeed = "wind_speed_10m_max"
        case weatherCode = "weather_code"
    }

    func toDomain() throws -> [DailyWeather] {
        let count = time.count

        let arraysHaveMatchingCounts = [
            temperatureMax.count,
            temperatureMin.count,
            precipitation.count,
            precipitationProbability.count,
            snowfall.count,
            windSpeed.count,
            weatherCode.count
        ].allSatisfy { $0 == count }

        guard arraysHaveMatchingCounts else {
            throw APIError.invalidResponse
        }

        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = "yyyy-MM-dd"

        return try time.indices.map { index in
            guard let date = formatter.date(from: time[index]) else {
                throw APIError.invalidResponse
            }

            return DailyWeather(
                id: time[index],
                date: date,
                maxTemperature: temperatureMax[index],
                minTemperature: temperatureMin[index],
                precipitation: precipitation[index],
                precipitationProbability: precipitationProbability[index] ?? 0,
                snowfall: snowfall[index],
                windSpeed: windSpeed[index],
                weatherCode: weatherCode[index]
            )
        }
    }
}
