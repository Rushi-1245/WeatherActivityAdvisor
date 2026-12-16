//
//  DailyForecastSection.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 16/12/26.
//


import SwiftUI

struct DailyForecastSection: View {
    let forecast: [DailyWeather]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("7-Day Forecast")
                .font(.title3.bold())

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(forecast) { day in
                        forecastCard(day)
                    }
                }
            }
        }
    }

    private func forecastCard(_ day: DailyWeather) -> some View {
        let condition = WeatherCondition.from(code: day.weatherCode)

        return VStack(spacing: 10) {
            Text(day.date.formatted(.dateTime.weekday(.abbreviated)))
                .font(.caption.weight(.semibold))

            Image(systemName: condition.symbol)
                .font(.title2)
                .symbolRenderingMode(.multicolor)
                .frame(height: 30)

            VStack(spacing: 3) {
                Text("\(Int(day.maxTemperature.rounded()))°")
                    .font(.headline)

                Text("\(Int(day.minTemperature.rounded()))°")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Label(
                "\(Int(day.precipitationProbability.rounded()))%",
                systemImage: "drop.fill"
            )
            .font(.caption2)
            .foregroundColor(.blue)
        }
        .frame(width: 82)
        .padding(.vertical, 12)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .accessibilityElement(children: .combine)
    }
}
