//
//  WeatherAPIService.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//


import Foundation

enum WeatherAPIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case requestFailed(Int)
    case invalidDate

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Unable to create the API URL."
        case .invalidResponse:
            return "The server returned an invalid response."
        case .requestFailed(let statusCode):
            return "Request failed with status code \(statusCode)."
        case .invalidDate:
            return "Unable to read a forecast date."
        }
    }
}

final class WeatherAPIService {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    // MARK: - City Search

    func searchCities(query: String) async throws -> [City] {
        var components = URLComponents(
            string: "https://geocoding-api.open-meteo.com/v1/search"
        )

        components?.queryItems = [
            URLQueryItem(name: "name", value: query),
            URLQueryItem(name: "count", value: "10"),
            URLQueryItem(name: "language", value: "en"),
            URLQueryItem(name: "format", value: "json")
        ]

        guard let url = components?.url else {
            throw WeatherAPIError.invalidURL
        }

        let response: GeocodingResponseDTO = try await request(url)

        return (response.results ?? []).map {
            City(
                id: $0.id,
                name: $0.name,
                country: $0.country,
                latitude: $0.latitude,
                longitude: $0.longitude,
                timezone: $0.timezone
            )
        }
    }

    // MARK: - Weather Forecast

    func fetchWeather(for city: City) async throws -> [DailyWeather] {
        var components = URLComponents(
            string: "https://api.open-meteo.com/v1/forecast"
        )

        components?.queryItems = [
            URLQueryItem(name: "latitude", value: "\(city.latitude)"),
            URLQueryItem(name: "longitude", value: "\(city.longitude)"),
            URLQueryItem(
                name: "daily",
                value: "temperature_2m_max,temperature_2m_min,precipitation_sum,precipitation_probability_max,snowfall_sum,wind_speed_10m_max,weather_code"
            ),
            URLQueryItem(name: "forecast_days", value: "7"),
            URLQueryItem(name: "timezone", value: city.timezone ?? "auto")
        ]

        guard let url = components?.url else {
            throw WeatherAPIError.invalidURL
        }

        let response: ForecastResponseDTO = try await request(url)
        let daily = response.daily

        let count = daily.time.count

        guard
            daily.temperatureMax.count == count,
            daily.temperatureMin.count == count,
            daily.precipitation.count == count,
            daily.precipitationProbability.count == count,
            daily.snowfall.count == count,
            daily.windSpeed.count == count,
            daily.weatherCode.count == count
        else {
            throw WeatherAPIError.invalidResponse
        }

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)

        return try (0..<count).map { index in
            guard let date = dateFormatter.date(from: daily.time[index]) else {
                throw WeatherAPIError.invalidDate
            }

            return DailyWeather(
                id: daily.time[index],
                date: date,
                maxTemperature: daily.temperatureMax[index],
                minTemperature: daily.temperatureMin[index],
                precipitation: daily.precipitation[index],
                precipitationProbability: daily.precipitationProbability[index] ?? 0,
                snowfall: daily.snowfall[index],
                windSpeed: daily.windSpeed[index],
                weatherCode: daily.weatherCode[index]
            )
        }
    }

    // MARK: - Network Request

    private func request<T: Decodable>(_ url: URL) async throws -> T {
        var urlRequest = URLRequest(url: url)
        urlRequest.timeoutInterval = 20

        let (data, response) = try await session.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw WeatherAPIError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw WeatherAPIError.requestFailed(httpResponse.statusCode)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}

