//
//  ActivityScoringEngine.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

struct ActivityScoringEngine: ActivityScoringProtocol {

    func generateRecommendations(
        from weather: [DailyWeather]
    ) -> [ActivityRecommendation] {

        guard !weather.isEmpty else {
            return []
        }

        return ActivityType.allCases
            .map { activity in
                let dailyScores = weather.map {
                    score(for: activity, weather: $0)
                }

                let averageScore = Int(
                    (Double(dailyScores.reduce(0, +)) /
                     Double(dailyScores.count)).rounded()
                )

                let bestIndex = dailyScores.indices.max {
                    dailyScores[$0] < dailyScores[$1]
                } ?? 0

                return ActivityRecommendation(
                    activity: activity,
                    score: averageScore,
                    bestDay: weather[bestIndex].date
                )
            }
            .sorted { $0.score > $1.score }
    }

    private func score(
        for activity: ActivityType,
        weather: DailyWeather
    ) -> Int {
        switch activity {
        case .skiing:
            skiingScore(weather)
        case .surfing:
            surfingScore(weather)
        case .outdoorSightseeing:
            outdoorScore(weather)
        case .indoorSightseeing:
            indoorScore(weather)
        }
    }

    private func skiingScore(_ weather: DailyWeather) -> Int {
        let snowfallScore = min(weather.snowfall * 12, 100)

        let temperatureScore: Double
        if (-8...0).contains(weather.maxTemperature) {
            temperatureScore = 100
        } else {
            temperatureScore = max(
                0,
                100 - abs(weather.maxTemperature + 4) * 10
            )
        }

        let condition = WeatherCondition.from(code: weather.weatherCode)
        let conditionScore = condition.isThunderstorm ? 20.0 : 100.0

        return weightedScore([
            (snowfallScore, 0.40),
            (temperatureScore, 0.35),
            (conditionScore, 0.25)
        ])
    }

    private func surfingScore(_ weather: DailyWeather) -> Int {
        let windScore: Double

        switch weather.windSpeed {
        case 10...25:
            windScore = 100
        case 5..<10, 25..<35:
            windScore = 65
        default:
            windScore = 25
        }

        let rainScore = 100 - weather.precipitationProbability
        let condition = WeatherCondition.from(code: weather.weatherCode)
        let conditionScore = condition.isThunderstorm ? 20.0 : 100.0

        return weightedScore([
            (windScore, 0.50),
            (rainScore, 0.25),
            (conditionScore, 0.25)
        ])
    }

    private func outdoorScore(_ weather: DailyWeather) -> Int {
        let averageTemperature =
            (weather.maxTemperature + weather.minTemperature) / 2

        let temperatureScore = max(
            0,
            100 - abs(averageTemperature - 22) * 6
        )

        let rainProbabilityScore =
            100 - weather.precipitationProbability

        let rainAmountScore = max(
            0,
            100 - weather.precipitation * 12
        )

        let windScore = max(0, 100 - weather.windSpeed * 2)

        let condition = WeatherCondition.from(code: weather.weatherCode)
        let conditionScore = condition.isThunderstorm ? 10.0 : 100.0

        return weightedScore([
            (temperatureScore, 0.30),
            (rainProbabilityScore, 0.25),
            (rainAmountScore, 0.20),
            (windScore, 0.15),
            (conditionScore, 0.10)
        ])
    }

    private func indoorScore(_ weather: DailyWeather) -> Int {
        let rainProbabilityScore = weather.precipitationProbability

        let rainAmountScore = min(weather.precipitation * 12, 100)

        let averageTemperature =
            (weather.maxTemperature + weather.minTemperature) / 2

        let temperatureScore = min(
            abs(averageTemperature - 22) * 5,
            100
        )

        let condition = WeatherCondition.from(code: weather.weatherCode)
        let conditionScore = condition.isThunderstorm ? 100.0 :
            (condition.isRain ? 90.0 : 60.0)

        return weightedScore([
            (rainProbabilityScore, 0.35),
            (rainAmountScore, 0.25),
            (temperatureScore, 0.20),
            (conditionScore, 0.20)
        ])
    }

    private func weightedScore(
        _ values: [(Double, Double)]
    ) -> Int {
        let result = values.reduce(0.0) {
            $0 + ($1.0 * $1.1)
        }

        return Int(min(max(result, 0), 100).rounded())
    }
}
