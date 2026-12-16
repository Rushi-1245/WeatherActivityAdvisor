//
//  WeatherSummaryCard.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 16/12/26.
//


import SwiftUI

struct WeatherSummaryCard: View {
    let city: City
    let weather: DailyWeather

    private var condition: WeatherCondition {
        WeatherCondition.from(code: weather.weatherCode)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("7-DAY WEATHER OVERVIEW")
                        .font(.caption.weight(.semibold))
                        .foregroundColor(.secondary)

                    Text("\(city.name), \(city.country)")
                        .font(.title2.bold())
                }

                Spacer()

                Image(systemName: condition.symbol)
                    .font(.system(size: 38))
                    .symbolRenderingMode(.multicolor)
            }

            Text(condition.description)
                .font(.headline)

            HStack(spacing: 24) {
                temperatureItem(
                    title: "Maximum",
                    value: weather.maxTemperature,
                    icon: "thermometer.high"
                )

                temperatureItem(
                    title: "Minimum",
                    value: weather.minTemperature,
                    icon: "thermometer.low"
                )

                temperatureItem(
                    title: "Wind",
                    value: weather.windSpeed,
                    suffix: " km/h",
                    icon: "wind"
                )
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.blue.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private func temperatureItem(
        title: String,
        value: Double,
        suffix: String = "°",
        icon: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(title, systemImage: icon)
                .font(.caption)
                .foregroundColor(.secondary)

            Text("\(Int(value.rounded()))\(suffix)")
                .font(.headline)
                .monospacedDigit()
        }
    }
}
